class AddUniquenessIndexesToMisc < ActiveRecord::Migration[5.2]
  def change
    remove_index :cash_appeals, [:cash_transaction_id]
    add_index :cash_appeals, [:cash_transaction_id], unique: true
    add_index :cash_balances, [:studio_id, :user_id], unique: true
    add_index :plan_template_requirements, [:category_id, :plan_template_id], unique: true, name: "index_requirements_on_category_id_and_plan_template_id"
    add_index :mentorships, :random_id, unique: true
    add_index :messages, :random_id, unique: true
  end
end
