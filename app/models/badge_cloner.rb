class BadgeCloner
  attr_accessor :studio, :cloner, :source_badge, :name, :category, :status_for_challenges

  def initialize studio:, cloner:, badge:, category: nil, params: {}, **options
    @studio = studio
    @cloner = cloner
    @source_badge = badge
    @name = params[:name] || @source_badge.name
    @category = category || Category.find_by(id: params[:category_id]) || @source_badge.category
    @status_for_challenges = options[:set_challenges_to_published] ? "published" : "draft"
  end

  def clone
    Badge.transaction do
      new_badge = create_clone
      add_milestones_and_challenges(new_badge)
      copy_image(new_badge) if source_badge.image.attached?
      new_badge
    end
  end

  private

    def create_clone
      network_studio_ids = Rails.application.credentials.dig(Rails.env.to_sym, :network_studios)&.values || []

      status = studio.random_id.in?(network_studio_ids) ? "draft" : source_badge.status

      badge_clone = studio.badges.build(source_badge.dup.attributes.merge({
        creator: cloner, name: name, clone_source_id: source_badge.id, category: category,
        status: status, launch_auto_schedule_start_date: nil, challenge_auto_schedule_start_date: nil,
        close_auto_schedule_start_date: nil, delivery_days: []
      }))
      badge_clone.randomize_id
      badge_clone.save!
      badge_clone
    end

    def add_milestones_and_challenges(clone)
      source_badge.milestones.active.includes(challenges: :challengeable).each do |milestone|
        milestone_clone = milestone.class.create!(milestone.dup.attributes.merge({ badge: clone }))

        # Clone badge_tasks
        milestone.active_and_draft_badge_tasks.each do |badge_task|
          DefaultChallengeCloner.new(
            studio: studio,
            challenge: badge_task.challenge,
            challenge_attributes: {
              parent: milestone_clone,
              creator: cloner,
              status: status_for_challenges
            },
            challengeable_attributes: {
              milestone_id: milestone_clone.id
            },
            copy_positions: true
          ).clone
        end

        # Clone launches
        if Flipper.enabled?(:launch_module, studio.school)
          milestone.active_and_draft_launches.each do |launch|
            DefaultChallengeCloner.new(
              studio: studio,
              challenge: launch.challenge,
              challenge_attributes: {
                parent: milestone_clone,
                creator: cloner,
                status: status_for_challenges
              },
              challengeable_attributes: {
                milestone_id: milestone_clone.id
              },
              copy_positions: true
            ).clone
          end

          milestone.active_and_draft_closes.each do |close|
            DefaultChallengeCloner.new(
              studio: studio,
              challenge: close.challenge,
              challenge_attributes: {
                parent: milestone_clone,
                creator: cloner,
                status: status_for_challenges
              },
              challengeable_attributes: {
                milestone_id: milestone_clone.id
              },
              copy_positions: true
            ).clone
          end
        end

        # Attach image
        milestone_clone.image.attach(milestone.image.blob) if milestone.image.attached?
      end
    end

    def copy_image badge_clone
      badge_clone.image.attach(source_badge.image.blob)
    end
end
