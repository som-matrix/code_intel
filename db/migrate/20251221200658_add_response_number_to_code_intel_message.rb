class AddResponseNumberToCodeIntelMessage < ActiveRecord::Migration[7.2]
  def change
    add_column :code_intel_messages, :response_number, :integer, null: false, default: 0
  end
end
