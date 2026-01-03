# db/migrate/20251228000600_create_invoices.rb
class CreateInvoices < ActiveRecord::Migration[8.0]
  def change
    create_table :invoices do |t|
      t.references :company, null: false, foreign_key: true

      t.string :external_id
      t.string :number
      t.date :issue_date
      t.date :due_date
      t.string :currency, null: false, default: "EUR"

      # Identification
      t.string :seller_siren
      t.string :buyer_siren
      t.string :buyer_name_raw
      t.references :buyer_counterparty, foreign_key: { to_table: :counterparties }, null: true

      # Readiness 2026
      t.string :delivery_address1
      t.string :delivery_zip
      t.string :delivery_city
      t.string :delivery_country

      t.string :operation_type, null: false, default: "unknown" # goods/services/mixed/unknown
      t.boolean :vat_on_debits # nullable => unknown

      # Montants en centimes
      t.bigint :total_ht_cents
      t.bigint :total_vat_cents
      t.bigint :total_ttc_cents

      t.jsonb :raw, null: false, default: {}
      t.timestamps
    end

    add_index :invoices, [:company_id, :external_id]
    add_index :invoices, [:company_id, :number]
    add_index :invoices, [:company_id, :buyer_siren]
    add_index :invoices, [:company_id, :issue_date]
    add_index :invoices, :raw, using: :gin
  end
end

