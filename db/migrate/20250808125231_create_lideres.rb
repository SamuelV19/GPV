class CreateLideres < ActiveRecord::Migration[7.0]
  def change
    create_table :lideres do |t|
      t.string :nombre, null: false
      t.string :apellido, null: true
      t.string :documento, null: true
      t.references :municipio, null: false, foreign_key: true, index: true
      t.string :telefono
      t.string :correo_electronico
      t.boolean :activo, default: true, null: false
      t.text :observaciones

      t.timestamps
    end

    add_index :lideres, [:municipio_id, :documento], unique: true, where: "documento IS NOT NULL"
  end
end
