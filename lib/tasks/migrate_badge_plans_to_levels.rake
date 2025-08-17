task :set_correct_studio_setting_for_uses_time_based_badge_plans => :environment do
  puts "Setting the correct studio setting for Uses Time Based Badge Plans... 🚀"

  Studio.where(uses_badge_planning: true).update_all(uses_time_based_badge_plans: true)
end

task :migrate_plan_templates_to_levels_for_alexander_only => :environment do
  puts "Migrating Plan Templates to Levels... 🚀"

  PlanTemplate.where(studio: School.find(School::MAIN_CAMPUS_ID).studios).each do |t|
    PlanTemplate.transaction do
      if t.levels.empty?
        level = t.levels.create(name: "Level 1")
        t.requirements.map { |r| r.number_of_badges.times { level.assignments.create(category_id: r.category_id) } }
        t.badge_plans.map { |b| b.assignments.update_all(plan_template_level_id: level.id) }
      end
    end
  end
end

task :migrate_plan_templates_to_levels_except_alexander => :environment do
  puts "Migrating Plan Templates to Levels... 🚀"

  PlanTemplate.where.not(studio: School.find(School::MAIN_CAMPUS_ID).studios).each do |t|
    PlanTemplate.transaction do
      if t.levels.empty?
        level = t.levels.create(name: "Level 1")
        t.requirements.map { |r| r.number_of_badges.times { level.assignments.create(category_id: r.category_id) } }
        t.badge_plans.map { |b| b.assignments.update_all(plan_template_level_id: level.id) }
      end
    end
  end
end

task :create_alexander_es_badge_plans => :environment do
  puts "Creating Badge Plans for Alexander ES... 🚀"

  BadgeAssignment.transaction do
    Studio.find_by(random_id: "24323d8b").students.map { |e| BadgePlan.create!(plan_template_id: 259, user: e, status: "locked") }
    PlanTemplate.find(259).badge_plans.map(&:setup_assignments_from_plan_template)

    BadgeAssignment.where(badge_plan: User.find_by(random_id: "e9713e7e").badge_plans, badge: Badge.where(random_id: ["16fe7abc", "2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "a008ab2e", "a0896969", "839f969b", "9aade8ce", "f8ac400d", "b2912199", "bc38f53a", "dbad4583", "e0653941", "6b58e26b", "bcf8eb9b", "1f21117a"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "c30604ca").badge_plans, badge: Badge.where(random_id: ["2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "839f969b", "9aade8ce", "f8ac400d", "b2912199", "bc38f53a", "dbad4583"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "9f6c1647").badge_plans, badge: Badge.where(random_id: ["16fe7abc", "c7e2056f", "2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "a008ab2e", "a0896969", "839f969b", "9aade8ce", "f8ac400d", "b2912199", "bc38f53a", "dbad4583", "e0653941", "6b58e26b", "39565d47", "00871198", "bcf8eb9b", "1f21117a", "59f98549", "d3b9ce35", "f4664d99", "64296995", "201a256d", "feaa7a12"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "8a444710").badge_plans, badge: Badge.where(random_id: ["2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "a008ab2e", "839f969b", "9aade8ce", "6b58e26b", "feaa7a12"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "aafcb1a9").badge_plans, badge: Badge.where(random_id: ["0e5fac99", "d74ecd2b", "4eb413ba", "6df82b04", "38ec5e1e", "c9543b45", "17a17d89"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "ffef4dfd").badge_plans, badge: Badge.where(random_id: ["2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "55699198").badge_plans, badge: Badge.where(random_id: ["16fe7abc", "2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "2edc950b", "4a0cc192", "33bf34ef"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "93683a22").badge_plans, badge: Badge.where(random_id: ["2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "2edc950b"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "03bec53f").badge_plans, badge: Badge.where(random_id: ["2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "839f969b", "bc38f53a"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "4d3cc704").badge_plans, badge: Badge.where(random_id: ["16fe7abc", "2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "a008ab2e", "a0896969", "839f969b", "9aade8ce", "f8ac400d", "b2912199", "bc38f53a", "dbad4583", "e0653941", "6b58e26b", "39565d47", "00871198", "bcf8eb9b", "1f21117a", "59f98549", "d3b9ce35", "f4664d99", "64296995", "201a256d", "feaa7a12"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "73f34461").badge_plans, badge: Badge.where(random_id: ["2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "c1a64751").badge_plans, badge: Badge.where(random_id: ["2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "cf4ebc77", "dfb9b133", "2edc950b", "96ba70ef"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "40a4d5a7").badge_plans, badge: Badge.where(random_id: ["16fe7abc", "e211c409", "2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "839f969b", "bc38f53a", "dbad4583", "e0653941", "f4664d99"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "a2ac8495").badge_plans, badge: Badge.where(random_id: ["16fe7abc", "2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "839f969b", "9aade8ce", "f8ac400d", "b2912199", "6b58e26b", "bcf8eb9b", "1f21117a", "59f98549", "feaa7a12"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "156be8ab").badge_plans, badge: Badge.where(random_id: ["2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "839f969b"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "a69a7f9d").badge_plans, badge: Badge.where(random_id: ["16fe7abc", "c7e2056f", "2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "a008ab2e", "a0896969", "839f969b", "9aade8ce", "f8ac400d", "b2912199", "bc38f53a", "dbad4583", "e0653941", "6b58e26b", "39565d47", "bcf8eb9b", "1f21117a", "59f98549", "d3b9ce35", "f4664d99", "64296995", "201a256d", "feaa7a12"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "ba77aa1d").badge_plans, badge: Badge.where(random_id: ["c9543b45"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "ef728824").badge_plans, badge: Badge.where(random_id: ["2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "cf4ebc77", "dfb9b133"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "56044975").badge_plans, badge: Badge.where(random_id: ["16fe7abc", "c7e2056f", "2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "a008ab2e", "a0896969", "6b58e26b", "39565d47", "feaa7a12"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "5f60dbbb").badge_plans, badge: Badge.where(random_id: "")).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "45ebfbac").badge_plans, badge: Badge.where(random_id: ["16fe7abc", "2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "3de5fd34").badge_plans, badge: Badge.where(random_id: ["2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "c84ca2e8", "2edc950b"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "28d0d0b7").badge_plans, badge: Badge.where(random_id: ["16fe7abc", "0404747e", "2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "a008ab2e", "a0896969", "839f969b", "9aade8ce", "f8ac400d", "b2912199", "bc38f53a", "dbad4583", "e0653941", "6b58e26b", "39565d47", "00871198", "bcf8eb9b", "1f21117a", "59f98549", "d3b9ce35", "f4664d99", "64296995", "201a256d", "feaa7a12"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "f0e1d048").badge_plans, badge: Badge.where(random_id: ["2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "a008ab2e", "a0896969", "839f969b", "9aade8ce", "f8ac400d", "b2912199", "bc38f53a", "dbad4583", "e0653941", "6b58e26b", "bcf8eb9b"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "ec42a8db").badge_plans, badge: Badge.where(random_id: ["16fe7abc", "2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "839f969b", "9aade8ce", "f8ac400d", "b2912199", "6b58e26b", "bcf8eb9b", "1f21117a", "feaa7a12"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "0a3379e0").badge_plans, badge: Badge.where(random_id: ["d74ecd2b", "4eb413ba", "6df82b04"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "62df5e91").badge_plans, badge: Badge.where(random_id: ["16fe7abc", "2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "a008ab2e", "839f969b", "9aade8ce", "f8ac400d", "bc38f53a", "e0653941", "6b58e26b", "f4664d99"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "d2c1b82b").badge_plans, badge: Badge.where(random_id: ["16fe7abc", "c7e2056f", "2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "839f969b", "9aade8ce", "f8ac400d", "b2912199", "dbad4583", "6b58e26b", "feaa7a12"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "6574ca3b").badge_plans, badge: Badge.where(random_id: ["16fe7abc", "2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "48d38b69", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "dbad4583", "6b58e26b"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "a636c961").badge_plans, badge: Badge.where(random_id: ["2bb17ece", "89033561", "4eb413ba", "6df82b04", "38ec5e1e", "cf4ebc77", "dfb9b133"])).update_all(status: "approved")
    BadgeAssignment.where(badge_plan: User.find_by(random_id: "43f9c386").badge_plans, badge: Badge.where(random_id: ["16fe7abc", "2bb17ece", "0e5fac99", "d74ecd2b", "89033561", "4eb413ba", "6df82b04", "9cedb922", "c84ca2e8", "38ec5e1e", "c9543b45", "17a17d89", "64c6ad27", "cf4ebc77", "dfb9b133", "2edc950b", "4a0cc192", "33bf34ef", "96ba70ef", "839f969b", "9aade8ce", "f8ac400d", "b2912199", "bcf8eb9b"])).update_all(status: "approved")
  end
end



task :migrate_badge_plans_to_levels => :environment do
  puts "Migrating Badge Plans to Levels... 🚀"
end
