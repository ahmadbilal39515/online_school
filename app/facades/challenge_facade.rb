class ChallengeFacade
  attr_reader :user, :challenge

  delegate :first_name, :name, to: :user, prefix: true
  delegate :due_date, :type, to: :challenge
  delegate :points_target, :points_instructions, :donut_points,
            to: :challengeable, prefix: true, allow_nil: true
  delegate :name, :description, to: :challengeable, prefix: true
  delegate :survey_task, to: :challengeable, allow_nil: true
  delegate :locked?, :participants, :prev_challenge, :next_challenge, to: :challengeable
  delegate :id, :random_id, :category_name, :category, :required, :optional?, :draft?,
           :not_yet_scheduled?, :student_scheduled?, :student_created?,
           :guide_notes, :mentor_notes, :type,
           :number_of_peer_approvals_required,
           :creator_first_name,
           :can_have_points_claimed, :is_rateable, :quick_link,
            to: :challenge, prefix: true

  delegate :status, :points_earned, :verified_points,
            to: :submission, allow_nil: true, prefix: true
  delegate :find_or_build_peer_review, :peer_approvals, to: :submission
  delegate :name, to: :badge, prefix: true
  delegate :id, to: :user, prefix: true

  def initialize challenge, user=nil, studio=nil
    @user = user
    @challenge = challenge
    @studio = studio
  end

  def challengeable
    @challenge.challengeable
  end

  def submission
    challenge.submissions.find_by(user: user) || NoSubmission.new(@challenge, @user)
  end

  def new_submission
    challenge.submissions.build(user: user)
  end

  def submissions
    @_submissions ||= challenge.submissions.includes(:user, :challenge, :versions, :peer_approvals, peer_reviews: :reviewer).order(created_at: :desc)
  end

  def custom_due_date
    challenge.custom_due_dates.find_by(user: user)
  end

  def new_custom_due_date
    challenge.custom_due_dates.build(user: user)
  end

  def students_without_submissions
    User.where(id: @studio.students.pluck(:id) - submissions.pluck(:user_id)).alphabetically
  end

  def due_date_for_user
    challenge.due_date_for(user)
  end

  def badge
    challengeable.badge if challengeable.respond_to?(:badge)
  end

  def comments_for_host host
    challenge.active_comments.select { |c| c.host_id == host.id }
  end

  def assigned_to_user
    challenge.assigned_to?(user)
  end
end
