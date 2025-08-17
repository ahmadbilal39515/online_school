module Tracking
  class LaunchesController < TrackingController
    before_action :set_launch, only: [:update, :edit, :show]
  
    def create
      @launch = milestone.launches.build(launch_params)
      update_launch_associations

      if @launch.valid?
        if current_studio.create_challenge(@launch, challenge_params.merge({ parent: milestone }))
          redirect_back fallback_location: current_studio_root_path, notice: "Launch added successfully"
        else
          render :new
        end
      else
        render :new, alert: "There was an error creating the launch"
      end
    end

    def show
      challenge_facade = ChallengeFacade.new(params[:id], current_school, current_studio)
      @launch = challenge_facade.challengeable 
    end

    def edit
    end

    def update
      update_launch_associations
      current_studio.update_challenge @launch, launch_params, challenge_params
      redirect_to school_studio_tracking_challenge_path(current_school, current_studio, @launch)
    end
  
    private

    def badge
      @_badge ||= current_studio.badges.find_by(random_id: params[:badge_id])
    end

    def milestone
      return nil unless badge

      milestone_id = form_params[:milestone_id].presence || params[:milestone_id]
      badge.milestones.find_by(id: milestone_id)
    end

    def update_launch_associations
      return unless params[:launch]

      tags = params[:launch][:tags] || []  # Default to an empty array if nil
      new_tags = @launch.update_tags(tags)
      params[:launch][:tags] = new_tags 
      
      @launch.update_intent(:raise, params[:launch][:raise_intent])
      @launch.update_intent(:inspire, params[:launch][:inspire_intent])
    end
  
    def set_launch
      challenge = current_studio.challenges.find_by(random_id: params[:id])
      @launch = challenge.challengeable
    end
  
    def form_params
      params.require(:launch).permit(
        :name, :can_have_custom_due_dates, :due_date, :due_date_time,
        :required, :status, :is_rateable, 
        :number_of_peer_approvals_required, :description,
        :can_have_points_claimed, :points_target, :points_instructions,
        :guide_notes, :has_soft_deadline, :can_have_submission_content,
        :quick_link, :category_id, :raise_intent, :inspire_intent, :milestone_id, :position, :mentor_notes, tags: []
      )
    end

    def launch_params
      l_params = form_params.slice(
        :name, :description, :points_instructions, :points_target,
        :position, :category_id
      )

      l_params[:tag_ids] = form_params[:tags].reject { |id| id.to_i == 0 } if form_params[:tags].present?
      l_params = l_params.merge({ milestone_id: milestone.id }) if milestone.present?
    
      l_params[:raise_intent] = SpeechIntent.find_or_create_by(intentable_type: "Launch", intent_type: "raise") if form_params[:raise_intent].present?
      l_params[:inspire_intent] = SpeechIntent.find_or_create_by(intentable_type: "Launch", intent_type: "inspire") if form_params[:inspire_intent].present?
    
      l_params
    end

    def challenge_params
      c_params = form_params.slice(
        :required, :status, :can_have_custom_due_dates, :can_have_points_claimed,
        :is_rateable, :guide_notes, :mentor_notes, :number_of_peer_approvals_required,
        :has_soft_deadline, :quick_link, :can_have_submission_content
      )

      c_params[:due_date] = due_date if form_params[:due_date].present?
      c_params[:parent] = milestone if milestone.present?

      if params[:dueDateRadios] == "auto_schedule"
        c_params[:scheduled_day] = params.dig(:challenge, :scheduled_day)
      else
        c_params[:scheduled_day] = nil
      end

      c_params
    end

    def due_date
      return nil unless form_params[:due_date]
      return nil if form_params[:due_date] == ""
      DueDateParser.new(form_params).parse
    end
  end
end