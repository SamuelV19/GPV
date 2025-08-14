class UpdateForeignKeyPersonasVotantesToLideres < ActiveRecord::Migration[7.1]
  def change
    if foreign_key_exists?(:personas_votantes, :liders)
      remove_foreign_key :personas_votantes, :liders
    end

    unless foreign_key_exists?(:personas_votantes, :lideres)
      add_foreign_key :personas_votantes, :lideres, column: :lider_id
    end
  end
end
