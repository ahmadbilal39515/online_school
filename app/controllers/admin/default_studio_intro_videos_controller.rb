class Admin::DefaultStudioIntroVideosController < AdminController
  def show
    @general_settings = GeneralSetting.find_or_create_by(id: 1)
  end

  def update
    @general_settings = GeneralSetting.find_or_create_by(id: 1).update(general_settings_params)
    redirect_to school_studio_admin_default_studio_intro_video_path(current_school, current_studio)
  end

  private

    def general_settings_params
      params.require(:general_setting).permit(:default_studio_intro_video)
    end
end