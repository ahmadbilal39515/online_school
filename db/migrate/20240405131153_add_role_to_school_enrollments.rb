class AddRoleToSchoolEnrollments < ActiveRecord::Migration[6.1]
  def change
    add_column :school_enrollments, :role, :string, null: false, default: "student"

    User.where.not(role: "student").each do |user|
      user.school_enrollments.update_all(role: user.role)
    end
  end
end
