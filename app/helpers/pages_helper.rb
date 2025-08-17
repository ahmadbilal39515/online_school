module PagesHelper
  def dynamic_logo_url
    if request.base_url == "https://journeytracker.actonmba.org"
      "https://actonacademy-static.s3.amazonaws.com/business_school_logo.png"
    else
      "https://actonacademy-static.s3.amazonaws.com/academy_logo.png"
    end
  end

  def dynamic_favicon_url
    if request.base_url == "https://journeytracker.actonmba.org"
      "https://actonacademy-static.s3.amazonaws.com/business_school_favicon.png"
    else
      "https://actonacademy-static.s3.amazonaws.com/academy_favicon.png"
    end
  end

  def mark_welcome_message_as_read
    current_user.update(has_seen_welcome_message: true)
  end

  def should_see_studio_welcome_message?
    return false if current_user.has_seen_welcome_message_for_studios && current_user.has_seen_welcome_message_for_studios.include?(current_studio.id)
    return false if current_studio.created_at.to_date < Date.parse("May 27, 2020")
    return true
  end

  def mark_studio_welcome_message_as_read studio: nil
    s = studio.presence || current_studio
    new_value = current_user.has_seen_welcome_message_for_studios ? current_user.has_seen_welcome_message_for_studios.push(s.id) : [s.id]
    current_user.update(has_seen_welcome_message_for_studios: new_value)
  end
end
