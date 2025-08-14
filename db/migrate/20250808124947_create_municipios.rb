class CreateMunicipios < ActiveRecord::Migration[7.0]
  def change
    create_table :municipios do |t|
      t.string :nombre, null: false
      t.string :codigo, null: true  
      t.text   :observaciones

      t.timestamps
    end

    add_index :municipios, :nombre, unique: true
    add_index :municipios, :codigo, unique: true
  end
end
