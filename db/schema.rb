# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.1].define(version: 2025_08_08_133514) do
  create_table "active_admin_comments", force: :cascade do |t|
    t.string "namespace"
    t.text "body"
    t.string "resource_type"
    t.integer "resource_id"
    t.string "author_type"
    t.integer "author_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author_type", "author_id"], name: "index_active_admin_comments_on_author"
    t.index ["namespace"], name: "index_active_admin_comments_on_namespace"
    t.index ["resource_type", "resource_id"], name: "index_active_admin_comments_on_resource"
  end

  create_table "admin_users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_admin_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_admin_users_on_reset_password_token", unique: true
  end

  create_table "barrios", force: :cascade do |t|
    t.string "nombre", null: false
    t.integer "municipio_id", null: false
    t.text "observaciones"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["municipio_id", "nombre"], name: "index_barrios_on_municipio_id_and_nombre", unique: true
    t.index ["municipio_id"], name: "index_barrios_on_municipio_id"
  end

  create_table "lideres", force: :cascade do |t|
    t.string "nombre", null: false
    t.string "apellido"
    t.string "documento"
    t.integer "municipio_id", null: false
    t.string "telefono"
    t.string "correo_electronico"
    t.boolean "activo", default: true, null: false
    t.text "observaciones"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["municipio_id", "documento"], name: "index_lideres_on_municipio_id_and_documento", unique: true, where: "documento IS NOT NULL"
    t.index ["municipio_id"], name: "index_lideres_on_municipio_id"
  end

  create_table "municipios", force: :cascade do |t|
    t.string "nombre", null: false
    t.string "codigo"
    t.text "observaciones"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["codigo"], name: "index_municipios_on_codigo", unique: true
    t.index ["nombre"], name: "index_municipios_on_nombre", unique: true
  end

  create_table "personas_votantes", force: :cascade do |t|
    t.string "primer_nombre", null: false
    t.string "segundo_nombre"
    t.string "primer_apellido", null: false
    t.string "segundo_apellido"
    t.string "documento", null: false
    t.date "fecha_nacimiento"
    t.string "telefono"
    t.string "direccion"
    t.integer "barrio_id", null: false
    t.integer "puesto_votacion_id", null: false
    t.integer "lider_id", null: false
    t.boolean "activo", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["barrio_id", "puesto_votacion_id"], name: "index_personas_votantes_on_barrio_id_and_puesto_votacion_id"
    t.index ["barrio_id"], name: "index_personas_votantes_on_barrio_id"
    t.index ["documento"], name: "index_personas_votantes_on_documento", unique: true
    t.index ["lider_id", "activo"], name: "index_personas_votantes_on_lider_id_and_activo"
    t.index ["lider_id"], name: "index_personas_votantes_on_lider_id"
    t.index ["puesto_votacion_id"], name: "index_personas_votantes_on_puesto_votacion_id"
  end

  create_table "puestos_votacion", force: :cascade do |t|
    t.string "nombre", null: false
    t.string "codigo"
    t.integer "barrio_id", null: false
    t.string "direccion"
    t.integer "capacidad"
    t.text "observaciones"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["barrio_id", "nombre"], name: "index_puestos_votacion_on_barrio_id_and_nombre", unique: true
    t.index ["barrio_id"], name: "index_puestos_votacion_on_barrio_id"
    t.index ["codigo"], name: "index_puestos_votacion_on_codigo", unique: true
  end

  add_foreign_key "barrios", "municipios"
  add_foreign_key "lideres", "municipios"
  add_foreign_key "personas_votantes", "barrios"
  add_foreign_key "personas_votantes", "lideres"
  add_foreign_key "personas_votantes", "puestos_votacion"
  add_foreign_key "puestos_votacion", "barrios"
end
