module ProgressHelper
  def is_in_progress? progress_number
    !progress_number.in? [0, 100]
  end

  def progress_to_sentence progress_number
    case progress_number
    when 0
      "not_yet_started"
    when 100
      "completed"
    else
      "in_progress"
    end
  end

  def tracker_points_for_weekday weekday
    return "" unless current_studio.uses_challenge_points
    "#{@tracker.points_for(points_type: 'earned', day: weekday)}pts/#{@tracker.points_for(points_type: 'target', day: weekday)}pts"
  end
end
