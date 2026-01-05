class AddRoleToCodeIntelMessage < ActiveRecord::Migration[7.2]
  def change
    add_column :code_intel_messages, :role, :string, null: false, default: "user"
  end
end
