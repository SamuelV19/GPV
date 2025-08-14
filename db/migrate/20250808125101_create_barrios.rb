class CreateBarrios < ActiveRecord::Migration[7.0]
  def change
    create_table :barrios do |t|
      t.string :nombre, null: false
      t.references :municipio, null: false, foreign_key: true, index: true
      t.text :observaciones

      t.timestamps
    end

    add_index :barrios, [:municipio_id, :nombre], unique: true
  end
end
