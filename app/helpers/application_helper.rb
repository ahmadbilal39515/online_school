module ApplicationHelper
  def namespaced? namespace
    controller_path.split('/').first == namespace
  end

  def url_include? string
    controller_path.split('/').include?(string)
  end

  def no_sidebar
    content_for(:no_sidebar) { "true" }
  end

  def no_navbar
    content_for(:no_navbar) { "true" }
  end

  def text_renderer text
    TextRenderer.new(text).render
  end

  def js_date date
    date && date.iso8601
  end

  def staging_banner?
    Rails.env.staging?
  end

  def milestone_challenge_position(challengeable)
    challenge = challengeable.challenge

    challengeable.milestone_challenge_position&.position
  end

  private

    def in_public_pages?
      controller_name.in?(["pages", "auth0", "logout", "errors", "magic_logins"]) ||
      controller_path.split('/').include?("public")
    end

    def in_school_errors?
      controller_name.in?(["school_errors"])
    end
end
