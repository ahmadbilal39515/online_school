class UserCreation
  attr_reader :user, :school, :password, :role

  def initialize user:, school:, password: nil, role: "student"
    @user = user
    @school = school
    @password = password
    @role = role
  end

  def call
    effective_password = password.presence || SecureRandom.hex(12)

    auth0_response = Auth0Api.new.create_user(user.email, user.name, effective_password )
    if auth0_response.parsed_response["error"].present?
      user.errors.add(:base, auth0_response.parsed_response["message"])
      return false
    else
      create_user(auth0_response)
      return true
    end
  end

  private

    def create_user auth0_response
      User.transaction do
        user.auth0_uid = auth0_response.parsed_response["user_id"]
        user.save!

        enrollment = create_school_enrollment!
        auto_enroll_in_studios_if_school_admin(enrollment)

        if password.present?
          NotificationsMailer.welcome_to_jt(user).deliver_now unless Current.school.id == School::BUSINESS_SCHOOL_ID
        else
          Auth0Api.new.password_reset(user.email)
        end
      end
    end

    def create_school_enrollment!
      SchoolEnrollment.create!(user: user, school: school, role: role)
    end

    def auto_enroll_in_studios_if_school_admin(enrollment)
      return unless role == "school_admin"

      school.studios.active.find_each do |studio|
        StudioEnrollment.create!(
          school_enrollment: enrollment,
          studio: studio,
          start_date: Time.zone.today
        )
      end
    end
end
