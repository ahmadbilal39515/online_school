class CategoryFinder
  attr_accessor :studio, :viewer, :challenges, :smart_methods

  def initialize studio:, viewer: nil, **options
    @studio = studio
    @viewer = viewer || NoUser.new
    @challenges = options[:challenges] || Challenge.none
    @smart_methods = options[:smart_methods] || SmartMethod.none
  end

  def call
    studio.categories.where(id: challenge_categories + smart_method_categories - hidden_category_ids).alphabetically
  end

  private

  def challenge_categories
    challenges.map(&:category_id).uniq
  end

  def smart_method_categories
    smart_methods.pluck(:category_id).uniq
  end

  def hidden_category_ids
    viewer.mentor? ? studio.hidden_from_mentors_categories : []
  end
end
