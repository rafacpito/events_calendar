class CreateTurns < ActiveRecord::Migration[8.1]
  def change
    create_table :turns do |t|
      t.references :user, null: false, foreign_key: true
      t.string :turn_type, null: false
      t.datetime :chosen_at, null: false

      t.timestamps
    end
  end
end
