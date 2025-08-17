module SubmissionsHelper
  def can_show_points? submission
    current_studio.uses_challenge_points &&
    ( (submission.challengeable_points_target.present? && submission.challengeable_points_target.present?) || (submission.points_earned.present? && submission.points_earned > 0) )
  end

  def submission_creation_button_text(challenge)
    if challenge.number_of_peer_approvals_required > 0
      "Submit for Review"
    elsif challenge.type == "Launch" || challenge.type == "Close"
      "I Attended"
    else
      "Complete"
    end
  end

  def human_readable_rateable_type(rating)
    if rating.rateable_type == "Challenge" && rating.submission.challenge.type == "Launch"
      "Launch"
    elseif rating.rateable_type == "Challenge" && rating.submission.challenge.type == "Close"
      "Close"
    else
      rating.rateable_type.humanize.downcase
    end
  end

  def rating_button_label(submission)
    case submission.challenge.type
    when "Launch" then "Rate this launch"
    when "Close"  then "Rate this close"
    else              "Rate this challenge"
    end
  end
  
end
