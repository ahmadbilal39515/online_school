module BadgeMgmt::BadgeCopiesHelper
  include ActionView::Helpers::FormOptionsHelper
  include ActionView::Helpers::TagHelper
  include ActionView::Context

  def studio_options_for_grouped_select
    grouped = all_active_schools_with_studios
      .index_by(&:id)
      .transform_values { |s| s.studios.active.order(:name) }

    ActionView::Base.new.options_for_grouped_select(grouped, :name, :id)
  end
end