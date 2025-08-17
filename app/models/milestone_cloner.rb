class MilestoneCloner
  attr_accessor :cloner, :source_milestone, :badge, :studio, :name, :position,
    :minutes_difference, :hours_difference

  def initialize cloner, milestone, params
    @cloner = cloner
    @source_milestone = milestone
    @badge = Badge.find_by(id: params[:badge_id]) || @source_milestone.badge
    @studio = @badge.studio
    @name = params[:name] || "Copy of #{ @source_milestone.name }"
    @position = params[:position] || nil
    @minutes_difference = (params[:minutes_difference] || 0).to_i
    @hours_difference = (params[:hours_difference] || 0).to_i
  end

  def clone
    ActiveRecord::Base.transaction do
      new_milestone = create_clone
      add_challenges(new_milestone)
      copy_image(new_milestone) if source_milestone.image.attached?
      new_milestone.dateshift_challenges(minutes_difference: minutes_difference, hours_difference: hours_difference) if !minutes_difference.zero? || !hours_difference.zero?

      new_milestone
    end
  end

  private

    def create_clone
      Milestone.create!(source_milestone.dup.attributes.merge({
        name: name, badge: badge, archived_at: nil, position: position, clone_source_id: source_milestone.id
      }))
    end

    def add_challenges milestone_clone
      source_milestone.challenges.where(challengeable_type: %w[BadgeTask Launch Close]).published_and_draft.map { |challenge|
        DefaultChallengeCloner.new(studio: studio, challenge: challenge,
          challenge_attributes: { parent: milestone_clone, creator: cloner },
          challengeable_attributes: { milestone_id: milestone_clone.id },
          copy_positions: true
        ).clone
      }
    end

    def copy_image milestone_clone
      milestone_clone.image.attach(source_milestone.image.blob)
    end
end
