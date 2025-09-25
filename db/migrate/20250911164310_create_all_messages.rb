class CreateAllMessages < ActiveRecord::Migration[7.1]
  def change
    create_table :all_messages do |t|
      t.string :message

      t.timestamps
    end
  end

  def down
    drop_table :all_messages
  end
end
