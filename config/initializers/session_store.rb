Rails.application.config.session_store :cookie_store,
  key: "_journey_tracker_session",
  expire_after: 14.days
