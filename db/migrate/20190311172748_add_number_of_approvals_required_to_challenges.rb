class AddNumberOfApprovalsRequiredToChallenges < ActiveRecord::Migration[5.2]
  def change
    add_column :challenges, :number_of_peer_approvals_required, :integer, null: false, default: 0
  end
end
