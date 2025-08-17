class ChallengeFinder
  attr_accessor :studio, :user, :viewer, :due_date, :statuses_to_show, :sort

  delegate :id, :updated_at, to: :user, prefix: true
  delegate :id, :updated_at, to: :studio, prefix: true

  def initialize studio:, user: nil, viewer:, due_date:, **options
    @studio = studio
    @due_date = due_date
    @user = user || NoUser.new
    @viewer = viewer
    @statuses_to_show = options[:statuses_to_show].presence || ["published"]
    @sort = options[:sort] || false
  end

  def call
    challenges = studio.challenges.where(id: challenges_to_show, status: statuses_to_show)
      .includes(:submissions, :ratings, :custom_due_dates, :assignees, challengeable: [:category, :challenge])
      .select { |c| c.assigned_to?(user) }

    if sort == "weekly"
      challenges.sort_by do |c|
        [
          c.due_date_for(user).try(:to_date) || Date.new(9999),
          c.milestone_position || 999999,
          c.position || 999999,
          c.due_date_for(user).try(:to_time) || Time.new(9999),
          c.name.to_s
        ]
      end
    elsif sort
      challenges.sort_by do |c|
        [
          c.due_date_for(user) || Time.new(9999),
          c.name.to_s
        ]
      end
    else
      challenges
    end
  end

  private
    def studio_wide_challenges
      Rails.cache.fetch("/studio-wide-challenges/#{studio_id}-#{studio_updated_at}/#{due_date.to_s}/#{statuses_to_show.join("-")}") do
        studio.challenges.where(due_date: due_date, status: statuses_to_show).includes(challengeable: :challenge)
      end
    end

    def badge_challenges
      studio_wide_challenges.or(custom_due_date_challenges).by_type("BadgeTask").includes(challengeable: [:badge, :category, :milestone, :challenge]).select { |c| c.active_through_tree? }
    end

    def custom_due_date_challenges
      studio.challenges.where(id: CustomDueDate.where(due_date: due_date, user: user).pluck(:challenge_id), can_have_custom_due_dates: true)
    end

    def smart_goal_challenges
      studio_wide_challenges.select { |c| c.challengeable_type == "SmartGoal" && c.creator_id == user_id }
    end

    def one_off_task_challenges
      studio_wide_challenges.select { |c| c.challengeable_type == "OneOffTask" }.select { |c| c.available_for(user) }
    end

    def reflection_question_challenges
      studio_wide_challenges.select { |c| c.challengeable_type == "ReflectionQuestion" }
    end

    def mentor_message_task_challenges
      studio_wide_challenges.select { |c| c.challengeable_type == "MentorMessageTask" }
    end

    def survey_task_challenges
      studio_wide_challenges.select { |c| c.challengeable_type == "SurveyTask" }
    end

    def quality_scoring_task_challenges
      studio_wide_challenges.select { |c| c.challengeable_type == "QualityScoringTask" }
    end

    def launch_challenges
      studio_wide_challenges.or(custom_due_date_challenges).by_type("Launch").includes(challengeable: [:badge, :category, :milestone, :challenge]).select { |c| c.challengeable_type == "Launch" && c.challengeable.active_through_tree? }
    end

    def close_challenges
      studio_wide_challenges.or(custom_due_date_challenges).by_type("Close").includes(challengeable: [:badge, :category, :milestone, :challenge]).select { |c| c.challengeable_type == "Close" && c.challengeable.active_through_tree? }
    end

    def challenges_to_show
      @_challenges_to_show ||= begin
        challenge_lists = [
          badge_challenges,
          smart_goal_challenges,
          one_off_task_challenges,
          reflection_question_challenges,
          mentor_message_task_challenges,
          survey_task_challenges,
          quality_scoring_task_challenges
        ]
    
        if Flipper.enabled?(:launch_module, @studio.school)
          challenge_lists << launch_challenges
          challenge_lists << close_challenges
        end
    
        challenge_lists.flatten
      end
    end
end
