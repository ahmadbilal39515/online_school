module FormsHelper
  def form_input_custom_id resource, input_name, form_namespace=nil
    string = ""
    string = string + form_namespace + "_" if form_namespace
    string = string + resource.class.name.underscore + "_" + input_name
    return string
  end
end
