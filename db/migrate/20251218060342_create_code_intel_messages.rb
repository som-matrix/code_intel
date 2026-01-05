class CreateCodeIntelMessages < ActiveRecord::Migration[7.2]
  def change
    create_table :code_intel_messages do |t|
      t.text :content, null: false
      t.references :chat, null: false, foreign_key: { to_table: :code_intel_chats }

      t.timestamps
    end
  end
end
