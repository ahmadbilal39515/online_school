class AddPolymorphicParentToTrackerNote < ActiveRecord::Migration[5.2]
  def change
    remove_column :tracker_notes, :parent_type, :string, null: false, default: ""
    add_reference :tracker_notes, :parent, polymorphic: true, index: true
  end
end
