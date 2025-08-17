class BadgeMgmt::BadgesController < BadgeMgmtController
  before_action :set_badge, only: [:show, :edit, :update, :destroy, :auto_schedule, :clear_schedule]

  def index
    @badges = fetch_badges
  end

  def show
  end

  def new
    @badge = current_studio.badges.build(
    launch_auto_schedule_start_date_time:    "09:00",
    challenge_auto_schedule_start_date_time: "15:00",
    close_auto_schedule_start_date_time:     "15:00"
  )
  end

  def create
    @badge = current_studio.badges.build(badge_params.merge({ creator: current_user }))
    if @badge.save!
      redirect_to [current_school, current_studio, :badge_mgmt, @badge], notice: "Badge added successfully"
    else
      render "new"
    end
  end

  def edit
    if params[:view] == 'global_network'
      session[:origin_school_id] = params[:origin_school_id]
      session[:origin_studio_id] = params[:origin_studio_id]
    end
  end

  def update
    if @badge.update(badge_params)
      if params[:view] == 'global_network' && params[:origin_school_id].present? && params[:origin_studio_id].present?
        redirect_to school_studio_badge_mgmt_badges_path(
          params[:origin_school_id],
          params[:origin_studio_id],
          view: 'global_network'
        )
      else
        redirect_to [current_school, current_studio, :badge_mgmt, @badge], notice: "Badge updated successfully"
      end
    else
      render :edit
    end
  end

  def destroy
    if @badge.archived?
      @badge.unarchive
      redirect_to school_studio_badge_mgmt_badges_path(current_school, current_studio, archived: true), notice: "Badge unarchived successfully"
    else
      @badge.archive
      redirect_to school_studio_badge_mgmt_badges_path(current_school, current_studio), notice: "Badge archived successfully"
    end
  end

  def auto_schedule
     @badge = current_studio.badges.find_by!(random_id: params[:id])
  end

  def update_schedule
    @badge = current_studio.badges.find_by!(random_id: params[:id])

    launch_start_date    = Date.parse(badge_params[:launch_auto_schedule_start_date]) rescue nil
    close_start_date     = Date.parse(badge_params[:close_auto_schedule_start_date]) rescue nil
    challenge_start_date = Date.parse(badge_params[:challenge_auto_schedule_start_date]) rescue nil
    delivery_days        = badge_params[:delivery_days]

    @badge.assign_attributes(
      launch_auto_schedule_start_date:    launch_start_date,
      challenge_auto_schedule_start_date: challenge_start_date,
      close_auto_schedule_start_date:     close_start_date,
      launch_auto_schedule_start_date_time:    badge_params[:launch_auto_schedule_start_date_time],
      challenge_auto_schedule_start_date_time: badge_params[:challenge_auto_schedule_start_date_time],
      close_auto_schedule_start_date_time:     badge_params[:close_auto_schedule_start_date_time],
      delivery_days: delivery_days
    )

    if @badge.save
      @badge.schedule_challenges(
        launch_start_date: launch_start_date,
        challenge_start_date: challenge_start_date,
        close_start_date: close_start_date,
        delivery_days: delivery_days
      )
      redirect_to badge_mgmt_path, notice: "Launches, closes, and challenges scheduled successfully."
    else
      render :auto_schedule
    end
  end

  def clear_schedule
    result = ClearBadgeScheduleService.call(@badge)

    if result.valid?
      flash.now[:notice] = result.data[:success_message]
    else
      flash.now[:alert] = result.data[:error_message]
    end

    redirect_to auto_schedule_school_studio_badge_mgmt_badge_path(current_school, current_studio, @badge)
  end

  private

    def fetch_badges
      if params[:view] == 'global_network'
        return Badge.none unless current_studio&.studio_type

        Badge.for_studio_type(current_studio.studio_type)
            .where(status: 'published')
            .to_a
            .sort_by { |badge| [badge.last_copied_at.present? ? 1 : 0, -badge.created_at.to_i] }

      elsif current_studio.present?
        current_studio.badges.includes(:category).published_and_draft.recently_edited
      else
        Badge.none
      end
    end

    def global_network_view?
      params[:view] == 'global_network' && current_user.has_global_network?
    end


    def set_badge
      @badge = Badge.find_by(random_id: params[:id])
      raise ActiveRecord::RecordNotFound, "Badge not found" unless @badge

      return if current_user.super_admin?

      if Flipper.enabled?(:badge_module, @badge.studio&.school)
        # New network badge behavior
        if params[:view] == 'global_network'
          network_studio_ids = Rails.application.credentials.dig(Rails.env.to_sym, :network_studios).map(&:last)
          unless network_studio_ids.include?(@badge.studio&.random_id)
            raise ActiveRecord::RecordNotFound, "Badge not accessible from this network context"
          end
        else
          unless @badge.studio_id == current_studio&.id
            raise ActiveRecord::RecordNotFound, "Badge does not belong to current studio"
          end
        end
      else
        # Legacy behavior
        unless @badge.studio_id == current_studio&.id
          raise ActiveRecord::RecordNotFound, "Badge not accessible in this context"
        end
      end
    end

    def badge_params
      params.require(:badge).permit(
        :name,
        :description,
        :image,
        :category_id,
        :requirements,
        :guide_notes,
        :approval_process,
        :number_of_peer_approvals_required,
        :status,
        :is_rateable,
        :can_have_submission_content,
        :challenge_auto_schedule_start_date,
        :launch_auto_schedule_start_date,
        :close_auto_schedule_start_date,
        :challenge_auto_schedule_start_date_time,
        :launch_auto_schedule_start_date_time,
        :close_auto_schedule_start_date_time,
        delivery_days: []
      )
    end

    def badge_mgmt_path
      [current_school, current_studio, :badge_mgmt, @badge]
    end

    def find_badge
      current_studio.badges.find_by!(random_id: params[:id])
    end
end
