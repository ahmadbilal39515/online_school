class AddAdditionalQuestionRequirementToSmartMethods < ActiveRecord::Migration[5.2]
  def change
    add_column :smart_methods, :additional_question_requirement, :string, null: false, default: "none"
  end
end
