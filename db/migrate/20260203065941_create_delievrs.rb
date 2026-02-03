class CreateDelievrs < ActiveRecord::Migration[8.1]
  def change
    create_table :delievrs do |t|
      t.references :order, null: false, foreign_key: true

      t.timestamps
    end
  end
end
