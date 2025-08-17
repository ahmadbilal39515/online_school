module ChartsHelper
  def chart_height_based_on_size size
    ( 400 + (size * 10) ).to_s + "px"
  end
end
