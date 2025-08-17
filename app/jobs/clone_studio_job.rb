class CloneStudioJob < ApplicationJob
  queue_as :default

  def perform(source_studio:, target_school:, name:, start_date:)
    StudioCloner.new(source_studio: source_studio, target_school: target_school, name: name, start_date: start_date).clone
  end
end
