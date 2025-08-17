class DefaultChallengeCloner
  attr_accessor :studio, :challenge, :challenge_attributes, :challengeable_attributes, :options

  def initialize(studio:, challenge:, challenge_attributes: {}, challengeable_attributes: {}, **options)
    @studio = studio
    @challenge = challenge
    @challenge_attributes = challenge_attributes
    @challengeable_attributes = challengeable_attributes
    @options = options
  end

  def clone
    cloned_challenge = studio.create_challenge(
      build_challengeable,
      challenge.dup.attributes.merge(modified_challenge_attributes)
    )

    clone_milestone_challenge_position(cloned_challenge)
  end

  private

    def clone_milestone_challenge_position(cloned_challenge)
      return unless original_position

      milestone_position = find_or_build_target_position(cloned_challenge)
      milestone_position.update!(
        position: computed_position,
        milestone_id: milestone_position.challengeable.milestone_id
      )
    end

    def original_position
      challengeable = challenge.challengeable
      # Only respond to for BadgeTask, Launch and Close
      challengeable.milestone_challenge_position if challengeable.respond_to?(:milestone_challenge_position)
    end

    def computed_position
      if options[:copy_challenge]
        challenge.milestone.milestone_challenge_positions.ordered.last&.position.to_i + 1
      else
        original_position.position
      end
    end

    def find_or_build_target_position(cloned_challenge)
      target = cloned_challenge.challengeable.reload
      target.milestone_challenge_position || target.build_milestone_challenge_position
    end

    def build_challengeable
      challengeable = challenge.challengeable.class.new(challenge.challengeable.dup.attributes.merge(modified_challengeable_attributes))
    end

    def modified_challenge_attributes
      attrs = default_challenge_attributes.merge(challenge_attributes)

      attrs[:due_date] = nil if reset_due_date?

      attrs
    end

    def reset_due_date?
      challengeable = challenge.challengeable
      challengeable.can_have_custom_due_dates ||
        challengeable.not_yet_scheduled? ||
        challenge.scheduled_day.present?
    end

    def modified_challengeable_attributes
      default_challengeable_attributes.merge(challengeable_attributes)
    end

    def default_challenge_attributes
      { clone_source_id: challenge.id, submissions_count: 0, status: "draft" }
    end

    def default_challengeable_attributes
      return { position: nil } if reset_position
      return {}
    end

    def reset_position
      ( challenge.challengeable_type == "BadgeTask" ) &&
      options[:copy_positions] != true
    end
end
