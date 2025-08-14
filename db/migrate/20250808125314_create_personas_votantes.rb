class CreatePersonasVotantes < ActiveRecord::Migration[7.0]
  def change
    create_table :personas_votantes do |t|
      t.string :primer_nombre, null: false
      t.string :segundo_nombre
      t.string :primer_apellido, null: false
      t.string :segundo_apellido
      t.string :documento, null: false
      t.date   :fecha_nacimiento
      t.string :telefono
      t.string :direccion
      t.references :barrio, null: false, foreign_key: true, index: true
      t.references :puesto_votacion, null: false, foreign_key: { to_table: :puestos_votacion }, index: true
      t.references :lider, null: false, foreign_key: true, index: true
      t.boolean :activo, default: true, null: false

      t.timestamps
    end

    add_index :personas_votantes, :documento, unique: true
    add_index :personas_votantes, [:barrio_id, :puesto_votacion_id]
    add_index :personas_votantes, [:lider_id, :activo]
  end
end
