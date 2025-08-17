module SchoolsHelper
  def school_logo_path school
    return url_for(school.logo) if school.logo.attached?

    if school.id == School::BUSINESS_SCHOOL_ID
      "business_school_logo.png"
    else
      "logo_blue.svg"
    end
  end

  def council_member_for_current_school? user
    user.student? && user.council_memberships.present?
  end

  def current_school_is_edge?
    current_school && current_school.id.in?(edge_schools_ids)
  end

  def current_school_is_business?
    current_school && current_school.id == School::BUSINESS_SCHOOL_ID
  end

  def is_network_school?(school)
    return false if school.nil?
    school.id.to_s == Rails.application.credentials.dig(Rails.env.to_sym, :network_school).to_s  || ENV['NETWORK_SCHOOL']
  end

  private

    def edge_schools_ids
      hogwarts = 58
      ascent = 184
      [School::MAIN_CAMPUS_ID, School::BUSINESS_SCHOOL_ID, School::TEMPLATE_SCHOOL_ID, hogwarts, ascent]
    end
end
