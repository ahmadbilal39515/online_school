module FilesHelper
  def file_preview_url resource
    resource.attached? ? url_for(resource) : "file_placeholder.png"
  end
end
