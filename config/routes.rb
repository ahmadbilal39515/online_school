require Rails.root.join("lib/flipper_ui_access_constraint")

Rails.application.routes.draw do

  constraints FlipperUIAccessConstraint.new(ENV.fetch("FLIPPER_FALLBACK_EMAILS", "").to_s.split(',').map(&:strip)) do
    mount Flipper::UI.app(Flipper) => "/flipper"
  end

  root "pages#home"
  resources :jt_embeds, only: :create
  resource :magic_login, only: :show

  resources :schools, only: [:show] do
    resources :attachments
    resource :waiting

    get "/no-studio", to: "school_errors#no_studio", via: :all

    namespace :admin do
      resources :users do
        resources :access_and_use_agreements, only: [:new, :create]
        get 'access_and_use_agreement/download', to: 'access_and_use_agreements#download', as: 'download_access_and_use_agreement'
      end
    end

    resources :studios do
      namespace :notifications do
        resource :settings, only: [:show, :update]
        resources :subscriptions, only: [:create, :destroy]
      end
      resources :notifications do
        collection do
          get "me", to: "notifications/me"
        end
      end
      resources :comments
      resources :versions, only: :show
      resources :ratings
      resource :set_as_primary, only: :create

      resources :submissions do
        resource :undo, controller: "submissions/undo"
      end

      namespace :progress do
        resources :users do
          # Paths for Elementary
          resources :smart_goals
          resources :reflections
          resources :donut_points

          # Paths for Middle and LP
          namespace :tracker do
            resource :daily, only: :show
            resource :weekly, only: :show
          end
          resource :badge_plan do
            resources :years, only: :show, controller: "badge_plans/years"
            resource :schedule, only: :show, controller: "badge_plans/schedule"
            resource :progress, only: :show, controller: "badge_plans/progress"
          end
          resource :badge_library, only: :show
          resource :pending_badge_review, only: :show
          resource :badge_plan_lock
          resource :history_lock
          resource :council_membership, only: [:create, :destroy]
          resources :badge_assignments do
            resource :level, only: [:edit, :update], controller: "badge_assignments/level"
            resource :set_to_transfer, only: :create, controller: "badge_assignments/set_to_transfer"
          end
          resources :one_off_tasks
          resources :mslp_smart_goals_rows
          resources :mslp_smart_goals
          resources :tracker_notes
          resources :badges do
            resource :badge_review, as: :review, path: "review"
            resource :badge_submission, as: :submission, path: "submission"
          end

          resources :challenges do
            resources :submissions
            resources :custom_due_dates
          end

          resources :survey_tasks do
            resources :survey_reviewee_submissions
          end

          resource :dashboard, only: :show
          resource :remote_chart, only: [:create]
        end

        namespace :reports do
          resource :studio_points, only: :show
          resource :student_points, only: :show
          resource :studio_smart_goals, only: :show
          resource :student_smart_goals, only: :show
        end

        resource :calendar
        resources :peer_reviews
      end # namespace progress

      namespace :tracking do
        namespace :tracker do
          resource :daily, only: :show
          resource :weekly, only: :show
        end
        resources :challenges do
          resource :copy, controller: "challenge_copies"
          resource :status
        end
        resources :one_off_tasks
        resources :badge_tasks
        resources :launches, only: [:show, :create, :update, :edit]
        resources :closes, only: [:show, :create, :update, :edit]
        resources :reflection_questions
        resources :survey_tasks
        resources :calendars
        resource :calendar_embed, only: [:show, :update]
        resources :smart_methods
      end # namespace tracking

      namespace :badge_mgmt do
        resources :badges do
          resources :milestones do
            resources :sorting, only: %i[update]
            resources :badge_tasks
            resources :launches
            resources :closes
            resource :publish_challenges, only: [:create, :destroy]
            resource :copy, controller: "milestone_copies"
            resource :dateshift, controller: "milestone_dateshifts"
          end
          resource :badge_guide_notes, as: :guide_notes, path: "guide_notes"
          resource :copy, controller: "badge_copies"
          resource :dateshift, controller: "badge_dateshifts"
          resource :status, only: [:show, :create]
          collection do
            get "archive", to: "archives#show"
            get "trash", to: "trashes#show"
          end
          member do
            get :auto_schedule
            patch :update_schedule
            patch :clear_schedule
          end
        end
        resources :plan_templates do
          resources :levels, controller: "plan_template_levels"
          resources :requirements, controller: "plan_template_requirements"
          resources :assignments, controller: "plan_template_badge_assignments"
          resource :copy, controller: "plan_template_copies"
        end
        resources :reviews
        resources :past_reviews
        namespace :reports do
          resource :badge_approvers, only: :show
          resource :earned_badges, only: :show
        end
      end # namespace badge_mgmt

      concern :user_administrable do
        resources :studio_enrollments
        get "/accesses" => "studio_enrollments#index", as: :accesses
        resources :password_resets, only: :create
        resources :invite_resends, only: :create
      end

      namespace :admin do
        resources :users, concerns: :user_administrable
        resource :everyone, only: :show
        resources :studios
        resources :categories
        resources :schools
        resources :years
        resources :sessions
        resource :default_studio_intro_video
      end # namespace admin

      namespace :cash do
        resource :studio
        namespace :reports do
          resource :ask
          resource :heatmap
        end
        resources :users, only: [:index, :show]
        resources :reasons
        resources :appeals, only: [:index, :show, :update] do
          resources :reviews, only: :create, controller: "appeal_reviews"
        end
        resources :resets
        resources :transactions do
          resources :appeals, only: [:new, :create]
        end
      end

      namespace :mentors do
        resource :me
        resources :mentorships
        resources :users, only: [:index, :show] do
          resources :mentors, only: :show
        end
      end

      namespace :surveys do
        resources :challenges do
          resources :results, only: :show
          resources :quality_scores
          resources :submissions
          resource :review_status, only: :create

          namespace :reports do
            resource :avg_rating, only: :show
            resource :avg_rating_per_question, only: :show
            resource :reviews, only: :show
            resource :sum_quality_scores, only: :show
          end
        end
      end

      namespace :directories do
        resource :studio, only: :show
        resource :school, only: :show
      end

      resources :survey_question_submissions, as: :survey_answers, only: [:show] do
        resource :discard, only: [:new, :create], controller: "surveys/answer_discards"
      end

      resources :post_boards, only: :show do
        resources :posts, only: [:new, :create]
      end

      resources :posts, only: [:show, :edit, :update, :destroy] do
        resource :pin, only: [:create, :destroy], controller: "post_pins"
      end

      resources :challenges do
        resources :submissions, only: [:new, :create]
      end
      resources :submissions, only: [:show, :edit, :update, :destroy]

      resources :profiles
      resource :my_profile do
        post :merge_account
      end
    end # end studio
  end # end school

  namespace :public, path: "pub" do
    namespace :mentors do
      resources :invites, only: :show do
        resource :accept, only: [:new, :show, :create]
      end
    end
  end

  post '/autosave', to: 'autosave#update'
  resources :attachments, only: [:create]
  resources :bug_reports, only: [:create]
  get "/" => "pages#home"
  get "/logout" => "logout#logout", as: :logout
  get "/auth/oauth2/callback" => "auth0#callback"
  get "/auth/failure" => "auth0#failure"
  get "/404", to: "errors#not_found", via: :all
  get "/500", to: "errors#internal_error", via: :all
end
