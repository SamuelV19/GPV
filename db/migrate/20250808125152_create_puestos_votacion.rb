class CreatePuestosVotacion < ActiveRecord::Migration[7.0]
  def change
    create_table :puestos_votacion do |t|
      t.string :nombre, null: false
      t.string :codigo, null: true
      t.references :barrio, null: false, foreign_key: true, index: true
      t.string :direccion
      t.integer :capacidad
      t.text :observaciones

      t.timestamps
    end

    add_index :puestos_votacion, [:barrio_id, :nombre], unique: true
    add_index :puestos_votacion, :codigo, unique: true
  end
end
