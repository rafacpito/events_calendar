class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name, null: false
      t.integer :skip_count, null: false, default: 0
      t.integer :queue_position, null: false

      t.timestamps
    end

    add_index :users, :queue_position, unique: true
  end
end
