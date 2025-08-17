class DeadlineInput < SimpleForm::Inputs::Base
  DEFAULT_TIME = "15:00:00"

  def input(wrapper_options = nil)
    merged_input_options = merge_wrapper_options(input_html_options, wrapper_options)
    @builder.select(attribute_name, hour_options, { selected: selected_value }, merged_input_options)
  end

  private

    def hour_options
      (0..23).flat_map do |h|
        [0, 15, 30, 45].map do |m|
          time_24h = format("%02d:%02d", h, m)
          time_12h = Time.parse(time_24h).strftime("%I:%M %p")
          [time_12h, time_24h] # Display label, actual value
        end
      end
    end

    def selected_value
      value = object.send(attribute_name) if object.respond_to?(attribute_name)

      return value if value.is_a?(String) && value.match?(/\A\d{2}:\d{2}\z/)

      return value.strftime("%H:%M") if value.respond_to?(:strftime)

      if value.nil?
        inferred_name = attribute_name.to_s.sub(/_time$/, "")
        inferred_value = object.send(inferred_name) if object.respond_to?(inferred_name)
        return inferred_value.strftime("%H:%M") if inferred_value.respond_to?(:strftime)
      end

      # Fallbacks
      case attribute_name.to_s
      when /launch/
        "09:00"
      when /close/, /challenge/
        "15:00"
      else
        DEFAULT_TIME
      end
    end
end
