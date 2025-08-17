module NetworkStudioFilterable
  extend ActiveSupport::Concern

  class_methods do
    def for_studio_type(type)
      studio_map = Rails.application.credentials.dig(Rails.env.to_sym, :network_studios)
      studio_random_id = studio_map[type]
      return none unless studio_random_id

      joins(:studio).where(studios: { random_id: studio_random_id })
    end
  end
end