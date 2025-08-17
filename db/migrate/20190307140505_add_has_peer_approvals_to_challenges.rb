class AddHasPeerApprovalsToChallenges < ActiveRecord::Migration[5.2]
  def change
    add_column :challenges, :has_peer_approvals, :boolean, null: false, default: false
  end
end
