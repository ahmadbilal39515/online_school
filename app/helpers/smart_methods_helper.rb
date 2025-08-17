module SmartMethodsHelper
  def humanize_smart_method_structure smart_method
    case smart_method.structure
    when "total"
      "Floating Units"
    when "cumulative"
      "Cumulative Units"
    when "points"
      "Points"
    end
  end

  def available_smart_method_structures smart_method
    collection = [
      ["Floating Units — I read 10 pages.", "total"],
      ["Cumulative Units — I am starting at page 10. I will get to page 20.", "cumulative"],
      ["Directly as points — I earned 10 points.", "points"]
    ]
    return collection if current_studio.uses_challenge_points || smart_method.structure == "points"
    return collection[0..1]
  end
end
