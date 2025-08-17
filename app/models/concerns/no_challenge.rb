class NoChallenge
  def random_id
    ""
  end

  def due_date
    nil
  end

  def formatted_due_date
    nil
  end

  def can_have_custom_due_dates
    false
  end

  def required
    false
  end

  def not_yet_scheduled?
    true
  end

  def status
    ""
  end

  def guide_notes
    ""
  end

  def mentor_notes
    ""
  end

  def can_have_points_claimed
    true
  end

  def has_soft_deadline
    false
  end

  def is_rateable
    false
  end

  def number_of_peer_approvals_required
    0
  end

  def quick_link
    ""
  end

  def can_have_submission_content
    false
  end

  def assignees
    User.none
  end

  def assignee_ids
    []
  end

  def submissions
    Submission.none
  end

  def badge
    nil
  end
end
