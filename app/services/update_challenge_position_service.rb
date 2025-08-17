class UpdateChallengePositionService < ApplicationService
  attr_accessor :challenge, :challengeable, :position_params

  def initialize(challenge, position_params)
    @challenge = challenge
    @challengeable = challenge.challengeable
    @position_params = position_params
  end

  def call
    update_challenge_position
    build_success_result
  rescue StandardError => e
    build_error_result(e)
  end

  private

  def update_challenge_position
    if same_milestone?
      reposition_within_milestone(to_milestone, position)
    else
      move_to_another_milestone(from_milestone, to_milestone, position)
    end
  end

  def build_success_result
    Result.new(
      {
        message: "Challenge position updated successfully",
        milestone_count: visible_challenges_count
      },
      status: :ok
    )
  end

  def build_error_result(error)
    Result.new({ error: error.message }, status: :unprocessable_entity)
  end

  def same_milestone?
    from_milestone == to_milestone
  end

  def from_milestone
    @from_milestone ||= Milestone.find(position_params["from_milestone_id"])
  end

  def to_milestone
    @to_milestone ||= Milestone.find(position_params["milestone_id"])
  end

  def position
    @position ||= position_params["position"].to_i
  end

  def visible_challenges_count
    challenge.school ? to_milestone.visible_challenges_for(challenge.school).count : 0
  end

  def reposition_within_milestone(milestone, position)
    # Normalize positions before update to ensure consistency
    NormalizePositionService.new(milestone).call

    milestone_challenge_position = MilestoneChallengePosition.find_by!(
      milestone: milestone,
      challengeable: challengeable
    )
    milestone_challenge_position.insert_at(position)

    # Normalize again after update to ensure no gaps
    NormalizePositionService.new(milestone).call
  end

  def move_to_another_milestone(_from_milestone, to_milestone, position)
    MilestoneChallengePosition.transaction do
      # Normalize source milestone positions before removing
      NormalizePositionService.new(_from_milestone).call if _from_milestone
      
      MilestoneChallengePosition.where(challengeable: challengeable).destroy_all

      challengeable.update_columns(milestone_id: to_milestone.id)
      challenge = challengeable.challenge
      challenge = Challenge.find_by(challengeable: challengeable) if challenge.blank?
      challenge&.update_columns(parent_type: Milestone.name, parent_id: to_milestone.id)

      # Normalize target milestone positions before inserting
      NormalizePositionService.new(to_milestone).call
      
      new_position = MilestoneChallengePosition.create!(
        milestone: to_milestone,
        challengeable: challengeable,
        position: position
      )
      new_position.insert_at(position) if new_position.respond_to?(:insert_at)
      
      # Normalize both milestones after the move
      NormalizePositionService.new(_from_milestone).call if _from_milestone
      NormalizePositionService.new(to_milestone).call
    end
  end
end
