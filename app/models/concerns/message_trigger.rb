module MessageTrigger
  extend ActiveSupport::Concern

  included do
    has_many :messages, as: :trigger
  end

  def challenge
    defined?(super) ? super : nil
  end
end
