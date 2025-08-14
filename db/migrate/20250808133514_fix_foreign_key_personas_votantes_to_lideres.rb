class FixForeignKeyPersonasVotantesToLideres < ActiveRecord::Migration[7.1]
  def change
    remove_foreign_key :personas_votantes, :liders
    add_foreign_key :personas_votantes, :lideres, column: :lider_id
  end
end
