module DueDateable
  extend ActiveSupport::Concern

  def formatted_due_date
    due_date.present? ? due_date.strftime("%b %e, %Y") : nil
  end
end
