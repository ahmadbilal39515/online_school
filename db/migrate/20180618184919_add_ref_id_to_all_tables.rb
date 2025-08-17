class AddRefIdToAllTables < ActiveRecord::Migration[5.2]
  def change
    add_column :badge_assignments, :ref_id, :integer
    add_column :badge_plans, :ref_id, :integer
    add_column :badge_tasks, :ref_id, :integer
    add_column :badges, :ref_id, :integer
    add_column :calendars, :ref_id, :integer
    add_column :categories, :ref_id, :integer
    add_column :challenges, :ref_id, :integer
    add_column :donut_points, :ref_id, :integer
    add_column :individual_tasks, :ref_id, :integer
    add_column :milestones, :ref_id, :integer
    add_column :plan_template_requirements, :ref_id, :integer
    add_column :plan_templates, :ref_id, :integer
    add_column :reflection_questions, :ref_id, :integer
    add_column :school_enrollments, :ref_id, :integer
    add_column :schools, :ref_id, :integer
    add_column :sessions, :ref_id, :integer
    add_column :smart_goals, :ref_id, :integer
    add_column :smart_methods, :ref_id, :integer
    add_column :studio_enrollments, :ref_id, :integer
    add_column :studios, :ref_id, :integer
    add_column :submissions, :ref_id, :integer
    add_column :users, :ref_id, :integer
    add_column :years, :ref_id, :integer
  end
end
