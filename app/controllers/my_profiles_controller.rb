class MyProfilesController < ApplicationController
  def show
    @user = current_user
  end

  def update
    current_user.update(user_params)
    redirect_to school_studio_my_profile_path(current_school, current_studio), notice: "Profile updated successfully."
  end

  def merge_account
  if invalid_merge_attempt?
    return redirect_to school_studio_my_profile_path(current_school, current_studio)
  end

  perform_merge

  flash[:notice] = "Accounts merged successfully."
  redirect_to school_studio_my_profile_path(current_school, current_studio)
end

  private

    def user_params
      params.require(:user).permit(:avatar, :about)
    end

    def mergee_user
      @mergee_user ||= User.find_by(email: merge_email)
    end
    
    def merge_email
      params.dig(:merge_account, :email).to_s.strip.downcase
    end
    
    def merge_password
      params.dig(:merge_account, :password).to_s
    end
    
    def invalid_merge_attempt?
      if mergee_user.nil?
        flash[:alert] = "No user found with that email."
        true
      elsif mergee_user == current_user
        flash[:alert] = "You can't merge your account with itself."
        true
      elsif !Auth0Api.new.valid_password?(mergee_user.email, merge_password)
        flash[:alert] = "Password is incorrect."
        true
      else
        false
      end
    end
    
    def perform_merge
      MergeUserAccountsService.call(main_user: current_user, mergee_user: mergee_user)
    end
end
