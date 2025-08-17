class Current < ActiveSupport::CurrentAttributes
  attribute :school, :studio, :user
  attribute :request_id, :user_agent, :ip_address
end
