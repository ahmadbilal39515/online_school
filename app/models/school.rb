class School < ApplicationRecord
  include RandomId, Archivable, Orderable, Flipper::Identifier
  MAIN_CAMPUS_ID = 1
  BUSINESS_SCHOOL_ID = 111
  TEMPLATE_SCHOOL_ID = 288

  has_many :studios
  has_many :active_studios, -> { active }, class_name: "Studio"
  has_many :categories, through: :studios
  has_many :school_enrollments
  has_many :studio_enrollments, through: :school_enrollments
  has_many :users, through: :school_enrollments
  has_many :school_admins, -> { school_admins.active }, through: :school_enrollments, source: :user
  has_many :faculty, -> { faculty.active }, through: :school_enrollments, source: :user
  has_many :badges, through: :studios

  has_one_attached :logo

  validates :name, :city, :country, :time_zone, presence: true

  def country_name
    iso_country = ISO3166::Country[country]
    iso_country.translations[I18n.locale.to_s] || iso_country.name
  end

  def students
    users.students.active
  end

  def studios_without_enrollment_for(invitee_user, inviter_user)
    if inviter_user.role.in?(%w[super_admin school_admin])
      studios.active - Studio.where(id: invitee_user.studio_enrollments.pluck(:studio_id))
    else
      available_studios = studios.active
      inviter_studios = inviter_user.studios
      invitee_studio_ids = invitee_user.studio_enrollments.pluck(:studio_id)

      available_studios
        .where(id: inviter_studios.select(:id))
        .where.not(id: invitee_studio_ids)
    end
  end

  def primary_studio_for user
    @primary_studio_for_user ||= {}
    @primary_studio_for_user[user.id] ||= find_primary_studio_for_user(user)
  end

  def set_up_new_school school_admin_params: {}
    School.transaction do
      save!
      set_up_school_admin(school_admin_params) if school_admin_params[:email]
    end
  end

  def self.network_school_id
    Rails.application.credentials.dig(Rails.env.to_sym, :network_school).to_s
  end

  def flipper_id
    "School:#{random_id}"
  end

  private

    def set_up_school_admin school_admin_params
      if school_admin = User.find_by(email: school_admin_params[:email].downcase)
        errors.add(:school_admin, "A user with this email address already exists.")
        raise ActiveRecord::Rollback
      else
        if Flipper.enabled?(:badge_module, self)
          school_admin = User.new(
            school_admin_params.merge({
              role: "school_admin",
              learner_mode_enabled: false
            })
          )
          school_admin.create_and_add_to_auth0(school: self, role: "school_admin")
        else
          school_admin = User.new(
            school_admin_params.merge({ role: "school_admin" })
          )
          school_admin.create_and_add_to_auth0(school: self, role: "school_admin")
        end
      end
    end

    def find_primary_studio_for_user(user)
      enrollments = studio_enrollments.where(school_enrollment: user.school_enrollments)
                                     .includes(:studio)
                                     .active
                                     .with_active_studio
  
      primary_enrollment = enrollments.find { |en| en.is_primary_studio }
      primary_enrollment&.studio || enrollments.last&.studio
    end
end
