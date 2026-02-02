class CreateAddresses < ActiveRecord::Migration[8.1]
  def change
    create_table :addresses do |t|
      t.string :city
      t.string :state
      t.integer :house_no
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
