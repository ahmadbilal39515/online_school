class DueDateParser
  def initialize form_params
    @form_params = form_params
  end

  def parse
    Time.zone.parse("#{ @form_params['due_date']} #{ time_from_form_params }")
  end

  private

    def time_from_form_params
      return "#{ @form_params['due_date(4i)'] }:#{ @form_params['due_date(5i)'] }" if @form_params['due_date(4i)']
      return "#{ @form_params['due_date_time'] }" if @form_params['due_date_time']
      nil
    end
end
