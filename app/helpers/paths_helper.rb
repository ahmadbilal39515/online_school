module PathsHelper
  def progress_path user
    if current_studio.elementary?
      [current_school, current_studio, :progress, user, :tracker, :daily]
    else
      [current_school, current_studio, :progress, user, :tracker, :weekly]
    end
  end

  def magic_login_link user
    magic_login_url(token: user.login_token)
  end
end
