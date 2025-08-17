class NoCategory
  def initialize options={}
    @name = options[:name]
  end

  def name
    @name.presence || "No Category"
  end

  def id
    nil
  end

  def persisted?
    false
  end
end
