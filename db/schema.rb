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

ActiveRecord::Schema[8.1].define(version: 2025_12_28_171831) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "pg_trgm"
  enable_extension "unaccent"

  create_table "companies", force: :cascade do |t|
    t.string "address1"
    t.string "address2"
    t.string "city"
    t.string "country", default: "FR", null: false
    t.datetime "created_at", null: false
    t.string "currency", default: "EUR", null: false
    t.string "name", null: false
    t.bigint "organization_id"
    t.string "siren"
    t.string "size_category", null: false
    t.datetime "updated_at", null: false
    t.string "vat_number"
    t.string "zip"
    t.index ["organization_id", "name"], name: "index_companies_on_organization_id_and_name"
    t.index ["organization_id"], name: "index_companies_on_organization_id"
    t.index ["siren"], name: "index_companies_on_siren"
  end

  create_table "counterparties", force: :cascade do |t|
    t.string "address1"
    t.string "address2"
    t.string "city"
    t.bigint "company_id", null: false
    t.string "country", default: "FR", null: false
    t.datetime "created_at", null: false
    t.string "email"
    t.string "external_id"
    t.string "kind", null: false
    t.jsonb "metadata", default: {}, null: false
    t.string "name", null: false
    t.string "name_normalized"
    t.string "phone"
    t.string "siren"
    t.string "siret"
    t.datetime "updated_at", null: false
    t.string "vat_number"
    t.string "zip"
    t.index ["company_id", "external_id"], name: "index_counterparties_on_company_id_and_external_id"
    t.index ["company_id", "name_normalized"], name: "index_counterparties_on_company_id_and_name_normalized"
    t.index ["company_id", "siren"], name: "index_counterparties_on_company_id_and_siren"
    t.index ["company_id"], name: "index_counterparties_on_company_id"
    t.index ["metadata"], name: "index_counterparties_on_metadata", using: :gin
  end

  create_table "import_batches", force: :cascade do |t|
    t.bigint "company_id", null: false
    t.datetime "created_at", null: false
    t.bigint "created_by_id"
    t.text "error_text"
    t.string "filename"
    t.string "kind", null: false
    t.jsonb "mapping", default: {}, null: false
    t.jsonb "stats", default: {}, null: false
    t.string "status", default: "uploaded", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id", "kind", "created_at"], name: "index_import_batches_on_company_id_and_kind_and_created_at"
    t.index ["company_id"], name: "index_import_batches_on_company_id"
    t.index ["created_by_id"], name: "index_import_batches_on_created_by_id"
    t.index ["status"], name: "index_import_batches_on_status"
  end

  create_table "invoices", force: :cascade do |t|
    t.bigint "buyer_counterparty_id"
    t.string "buyer_name_raw"
    t.string "buyer_siren"
    t.bigint "company_id", null: false
    t.datetime "created_at", null: false
    t.string "currency", default: "EUR", null: false
    t.string "delivery_address1"
    t.string "delivery_city"
    t.string "delivery_country"
    t.string "delivery_zip"
    t.date "due_date"
    t.string "external_id"
    t.date "issue_date"
    t.string "number"
    t.string "operation_type", default: "unknown", null: false
    t.jsonb "raw", default: {}, null: false
    t.string "seller_siren"
    t.bigint "total_ht_cents"
    t.bigint "total_ttc_cents"
    t.bigint "total_vat_cents"
    t.datetime "updated_at", null: false
    t.boolean "vat_on_debits"
    t.index ["buyer_counterparty_id"], name: "index_invoices_on_buyer_counterparty_id"
    t.index ["company_id", "buyer_siren"], name: "index_invoices_on_company_id_and_buyer_siren"
    t.index ["company_id", "external_id"], name: "index_invoices_on_company_id_and_external_id"
    t.index ["company_id", "issue_date"], name: "index_invoices_on_company_id_and_issue_date"
    t.index ["company_id", "number"], name: "index_invoices_on_company_id_and_number"
    t.index ["company_id"], name: "index_invoices_on_company_id"
    t.index ["raw"], name: "index_invoices_on_raw", using: :gin
  end

  create_table "organizations", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "encrypted_password", null: false
    t.bigint "organization_id", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.string "role", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["organization_id"], name: "index_users_on_organization_id"
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["role"], name: "index_users_on_role"
  end

  create_table "validation_issues", force: :cascade do |t|
    t.string "code", null: false
    t.bigint "company_id", null: false
    t.datetime "created_at", null: false
    t.string "message", null: false
    t.jsonb "payload", default: {}, null: false
    t.datetime "resolved_at"
    t.bigint "resolved_by_id"
    t.string "severity", default: "major", null: false
    t.string "status", default: "open", null: false
    t.bigint "subject_id"
    t.string "subject_type", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id", "code"], name: "index_validation_issues_on_company_id_and_code"
    t.index ["company_id", "status", "severity"], name: "index_validation_issues_on_company_id_and_status_and_severity"
    t.index ["company_id"], name: "index_validation_issues_on_company_id"
    t.index ["payload"], name: "index_validation_issues_on_payload", using: :gin
    t.index ["resolved_by_id"], name: "index_validation_issues_on_resolved_by_id"
    t.index ["subject_type", "subject_id"], name: "index_validation_issues_on_subject_type_and_subject_id"
  end

  add_foreign_key "companies", "organizations"
  add_foreign_key "counterparties", "companies"
  add_foreign_key "import_batches", "companies"
  add_foreign_key "import_batches", "users", column: "created_by_id"
  add_foreign_key "invoices", "companies"
  add_foreign_key "invoices", "counterparties", column: "buyer_counterparty_id"
  add_foreign_key "users", "organizations"
  add_foreign_key "validation_issues", "companies"
  add_foreign_key "validation_issues", "users", column: "resolved_by_id"
end
