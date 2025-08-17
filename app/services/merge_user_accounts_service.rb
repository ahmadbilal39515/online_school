class MergeUserAccountsService
    def self.call(main_user:, mergee_user:)
      new(main_user, mergee_user).call
    end
  
    def initialize(main_user, mergee_user)
      @main = main_user
      @mergee = mergee_user
    end
  
    def call
      ActiveRecord::Base.transaction do
        transfer_records
        archive_mergee
      end
    end
  
    private
  
    def transfer_records
      models_with_user_id.each do |model|
        next unless model.column_names.include?("user_id")
    
        if model == SchoolEnrollment
          transfer_school_enrollments
        else
          transfer_model_safely(model)
        end
      end
    end

    def transfer_model_safely(model)
      model.where(user_id: @mergee.id).find_each do |record|
        begin
          record.update!(user_id: @main.id)
        rescue ActiveRecord::RecordNotUnique, ActiveRecord::RecordInvalid => e
          resolve_conflict(record, e)
        end
      end
    end

    def resolve_conflict(record, error)
      Rails.logger.info "Skipping #{record.class.name}##{record.id} due to conflict: #{error.message}"
      record.destroy! # or archive it, or log it for manual review
    end

    def transfer_school_enrollments
      SchoolEnrollment.where(user_id: @mergee.id).find_each do |enrollment|
        existing = SchoolEnrollment.find_by(user_id: @main.id, school_id: enrollment.school_id)

        if existing
          # Upgrade role if necessary
          if role_rank(enrollment.role) > role_rank(existing.role)
            existing.update!(role: enrollment.role)
          end
          reassign_studio_enrollments(enrollment)
          enrollment.destroy!
        else
          enrollment.update!(user_id: @main.id)
        end
      end
    end

    def role_rank(role)
      case role
      when "super_admin" then 3
      when "school_admin" then 2
      when "guide" then 1
      else 0 # student
      end
    end

    def duplicate_school_enrollment?(enrollment)
      SchoolEnrollment.exists?(
        user_id: @main.id,
        school_id: enrollment.school_id
      )
    end
    
    def reassign_studio_enrollments(enrollment)
      target_enrollment = SchoolEnrollment.find_by(
        user_id: @main.id,
        school_id: enrollment.school_id
      )
    
      return unless target_enrollment
    
      StudioEnrollment.where(school_enrollment_id: enrollment.id).find_each do |studio_enrollment|
        unless StudioEnrollment.exists?(
          studio_id: studio_enrollment.studio_id,
          school_enrollment_id: target_enrollment.id
        )
          studio_enrollment.update!(school_enrollment_id: target_enrollment.id)
        else
          studio_enrollment.destroy! # safe to delete duplicate
        end
      end
    end
 
    def models_with_user_id
      [
        AccessAndUseAgreement,
        Attachment,
        BadgePlan,
        CashAppeal,
        CashBalance,
        ChallengeAssignment,
        Comment,
        CouncilMembership,
        CustomDueDate,
        DonutPoint,
        MentorInvite,
        NotificationSubscription,
        Rating,
        SchoolEnrollment,
        SmartGoalRow,
        Submission,
        SurveyRevieweeAssignment,
        TrackerNote,
        Version
      ]
    end
  
    def archive_mergee
      @mergee.update!(archived_at: Time.current, email: "merged_#{@mergee.id}_#{@mergee.email}")
    end
  end