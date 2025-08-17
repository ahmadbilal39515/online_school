class EnableGlobalNetworkDefaultsForSchools < ActiveRecord::Migration[7.0]
  def up
    School.find_each do |school|
      school.update!(
        global_network: true,
        auto_global_roles: ['owners', 'guides', 'students', 'parents']
      )
    end
  end

  def down
    School.find_each do |school|
      school.update!(
        global_network: false,
        auto_global_roles: []
      )
    end
  end
end