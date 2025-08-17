class SmartGoalRow < ApplicationRecord
  attr_accessor :category_id

  before_validation :move_date_to_beginning_of_week

  belongs_to :smart_method
  belongs_to :user, touch: true

  has_one :category, through: :smart_method

  validates :smart_method_id, uniqueness: { scope: [:user_id, :date] }

  delegate :name, to: :category, prefix: true
  delegate :studio, to: :category
  delegate :smart_methods_in_use, to: :tracker, prefix: true

  def category
    super || Category.find_by(id: category_id)
  end

  def available_smart_methods
    category.active_smart_methods - tracker_smart_methods_in_use
  end

  def tracker
    @_tracker ||= TrackerFacade.new(user, studio, user, date: date.to_s)
  end

  private

    def move_date_to_beginning_of_week
      self.date = date.beginning_of_week if date.present?
    end
end
