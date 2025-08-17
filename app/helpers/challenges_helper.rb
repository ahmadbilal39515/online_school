module ChallengesHelper
  def icon_for_challenge_status status
    return '<i data-feather="check"></i>'.html_safe if status.in? ["completed", "complete", "late", "opted-out"]
    return '<i data-feather="play" class="icon-sm"></i>'.html_safe if status.in? ["pending", "overdue"]
    return '<i data-feather="more-horizontal"></i>'.html_safe if status.in? ["in_review"]
  end
  
  def challenge_type_badge(challenge)
    obj = challenge.challengeable

    type_badge =
      if obj.is_a?(BadgeTask)
        '<div class="bit pill sm badge-task">Challenge</div>'
      elsif obj.is_a?(Launch)
        '<div class="bit pill sm launch">Launch</div>'
      elsif obj.is_a?(Close)
        '<div class="bit pill sm launch">Close</div>'
      end

    day_badge = %(<div class="bit">
      <span class="pill sm p-1 ml-2"> Day #{challenge.scheduled_day} </span>
    </div>)

    (type_badge + day_badge).html_safe
  end
end
