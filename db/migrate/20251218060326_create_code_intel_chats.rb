class CreateCodeIntelChats < ActiveRecord::Migration[7.2]
  def change
    create_table :code_intel_chats do |t|
      t.string :title, null: false
      t.jsonb :metadata

      t.timestamps
    end
  end
end
