module ArchiveHelper
  def archive_toggle_button resource, path
    if resource.archived?
      link_to "Unarchive", path, method: :delete
    else
      link_to "Archive", path, method: :delete
    end
  end

  def archives_action resource
    resource.archived? ? "Unarchive" : "Archive"
  end

  def view_archives_toggle_button path
    if params[:archived].present?
      link_to "View active", path, class: "button button-border"
    else
      link_to "View archived", path + "?archived=true", class: "button button-border"
    end
  end
end
