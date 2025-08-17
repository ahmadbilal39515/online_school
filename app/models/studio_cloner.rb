class StudioCloner
  attr_accessor :source_studio, :target_school, :name, :start_date

  def initialize source_studio:, target_school:, **args
    @source_studio = source_studio
    @target_school = target_school
    @name = args[:name] || @source_studio.name
    @start_date = args[:start_date].present? && Date.parse(args[:start_date])
  end

  def clone
    Studio.transaction do
      new_studio = create_clone
      add_years_and_sessions(new_studio)
      add_categories(new_studio)
      add_badges(new_studio)
      add_badge_plan_templates(new_studio)
      add_smart_methods(new_studio)
      add_eagle_buck_reasons(new_studio)
      add_bulletin_board_posts(new_studio)
      shift_challenge_due_dates(new_studio) if time_zone_difference_in_hours != 0
      remove_unnecessary_attributes(new_studio)
      new_studio
    end
  end

  private

    def create_clone
      studio_clone = target_school.studios.build(source_studio.dup.attributes.merge({ name: name, clone_source_id: source_studio.id, can_be_used_as_template: false }))
      studio_clone.randomize_id && studio_clone.save!
      studio_clone
    end

    def add_years_and_sessions new_studio
      source_studio.years.each do |year|
        new_year = Year.create! year.dup.attributes.merge({ studio: new_studio, start_date: (year.start_date + dateshift_in_days.days), end_date: (year.end_date + dateshift_in_days.days) })
        year.sessions.map { |s| Session.create! s.dup.attributes.merge({ year: new_year, start_date: (s.start_date + dateshift_in_days.days), end_date: (s.end_date + dateshift_in_days.days) }) }
      end
    end

    def add_categories new_studio
      source_studio.categories.each do |category|
        cat = Category.new category.dup.attributes.merge({ studio: new_studio, clone_source_id: category.id })
        cat.randomize_id
        cat.save!
      end
    end

    def add_badges new_studio
      source_studio.badges.published_and_archived.map { |badge| BadgeCloner.new(studio: new_studio, cloner: Current.user, badge: badge, category: find_category(new_studio, badge.category), set_challenges_to_published: true).clone }
    end

    def add_badge_plan_templates new_studio
      source_studio.plan_templates.active.each do |plan_template|
        pt = PlanTemplate.new plan_template.dup.attributes.merge({ studio: new_studio })
        pt.randomize_id
        pt.save!

        plan_template.levels.by_position.map { |level| PlanTemplateLevel.create! level.dup.attributes.merge({ plan_template: pt, clone_source_id: level.id }) }
        plan_template.requirements.map { |requirement| PlanTemplateRequirement.create! requirement.dup.attributes.merge({ plan_template: pt, category: find_category(new_studio, requirement.category) }) }
        plan_template.assignments.map { |assignment| PlanTemplateBadgeAssignment.create! assignment.dup.attributes.merge({ plan_template_level: find_level(new_studio, assignment.plan_template_level), badge: find_badge(new_studio, assignment.badge), category: find_category(new_studio, assignment.category) }) }
      end
    end

    def add_smart_methods new_studio
      source_studio.smart_methods.active.each do |smart_method|
        sm = SmartMethod.new smart_method.dup.attributes.merge({ category: find_category(new_studio, smart_method.category) })
        sm.randomize_id
        sm.save!
      end
    end

    def add_eagle_buck_reasons new_studio
      source_studio.active_cash_transaction_reasons.each do |reason|
        rea = CashTransactionReason.new reason.dup.attributes.merge({ studio: new_studio })
        rea.randomize_id
        rea.save!
      end
    end

    def add_bulletin_board_posts new_studio
      source_studio.post_board_posts.active.each do |post|
        rea = Post.new post.dup.attributes.merge({ post_board: new_studio.post_board, clone_source_id: post.id, skip_notifications_on_create: true })
        rea.randomize_id
        rea.save!
      end
    end

    def find_category new_studio, source_studio_category
      new_studio.categories.find_by(clone_source_id: source_studio_category.id)
    end

    def find_level new_studio, source_studio_level
      new_studio.plan_template_levels.find_by(clone_source_id: source_studio_level.id)
    end

    def find_badge new_studio, source_studio_badge
      new_studio.badges.find_by(clone_source_id: source_studio_badge && source_studio_badge.id)
    end

    def shift_challenge_due_dates new_studio
      new_studio.challenges.map { |c| c.shift_due_date(hours_difference: time_zone_difference_in_hours + dateshift_in_hours) }
    end

    def time_zone_difference_in_hours
      time_now = Time.now
      source_utc_delta_in_hours = time_now.in_time_zone(source_studio.time_zone).utc_offset / 1.hour
      target_utc_delta_in_hours = time_now.in_time_zone(target_school.time_zone).utc_offset / 1.hour
      source_utc_delta_in_hours - target_utc_delta_in_hours
    end

    def dateshift_in_days
      return 0 unless start_date && source_studio_first_year
      @_dateshift_in_days ||= (start_date - source_studio_first_year.start_date).to_i
    end

    def dateshift_in_hours
      @_dateshift_in_hours ||= dateshift_in_days * 24
    end

    def source_studio_first_year
      source_studio.years.first
    end

    def remove_unnecessary_attributes new_studio
      new_studio.update(description: "", calendar_embed_code: "")
    end
end
