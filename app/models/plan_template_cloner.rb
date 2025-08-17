class PlanTemplateCloner
  attr_accessor :source_plan, :cloner, :name

  def initialize source_plan, cloner, params
    @source_plan = source_plan
    @cloner = cloner
    @name = params[:name] || @source_plan.name
  end

  def clone
    PlanTemplate.transaction do
      new_plan = create_clone
      add_categories(new_plan)
      add_levels_and_assignments(new_plan)
      new_plan
    end
  end

  private

    def create_clone
      plan_clone = PlanTemplate.new(@source_plan.dup.attributes.merge({
        creator: cloner, name: name
      }))
      plan_clone.randomize_id
      plan_clone.save!
      plan_clone
    end

    def add_categories plan_clone
      source_plan.requirements.each do |requirement|
        requirement.class.create!(requirement.dup.attributes.merge({ plan_template: plan_clone }))
      end
    end

    def add_levels_and_assignments plan_clone
      source_plan.levels.by_position.each do |level|
        level_clone = level.class.create!(level.dup.attributes.merge({ plan_template: plan_clone }))
        add_assignments(level, level_clone)
      end
    end

    def add_assignments level, level_clone
      level.assignments.map { |assignment| assignment.class.create!(assignment.dup.attributes.merge({ plan_template_level: level_clone })) }
    end
end
