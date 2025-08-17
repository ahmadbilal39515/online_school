module AvatarsHelper
  def avatar_url resource, options={}
    size = options[:size].presence || "80x80^"
    (resource.avatar.attached? && resource.avatar.variable?) ? resource.avatar.variant(resize: size, gravity: "center", auto_orient: true) : "avatar.svg"
  end
end
