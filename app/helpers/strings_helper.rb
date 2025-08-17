module StringsHelper
  def indefinite_articlerize word
    %w(a e i o u).include?(word[0].downcase) ? "an #{word}" : "a #{word}"
  end

  def humanize_boolean boolean
    boolean ? 'Yes' : 'No'
  end

  def pluralize_attendee_name count
    count.to_s + " " + (count == 1 ? current_school.attendee_singular : current_school.attendee_plural)
  end

  def first_names users
    if users.present?
      users.map(&:first_name).to_sentence
    else
      "No one."
    end
  end

  def list array
    case array.length
    when 0
      "".html_safe
    when 1
      array[0]
    else
      safe_join(array[0..-1], "<br />")
    end
  end

  def possessive string
    string + "'s"
  end
end
