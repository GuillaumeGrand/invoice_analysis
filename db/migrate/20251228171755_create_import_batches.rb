# db/migrate/20251228000700_create_import_batches.rb
class CreateImportBatches < ActiveRecord::Migration[8.0]
  def change
    create_table :import_batches do |t|
      t.references :company, null: false, foreign_key: true

      t.string :kind, null: false # counterparties / invoices
      t.string :filename
      t.string :status, null: false, default: "uploaded" # uploaded/mapped/processing/done/failed

      t.jsonb :mapping, null: false, default: {}
      t.jsonb :stats, null: false, default: {}
      t.text :error_text

      t.references :created_by, foreign_key: { to_table: :users }, null: true
      t.timestamps
    end

    add_index :import_batches, [:company_id, :kind, :created_at]
    add_index :import_batches, :status
  end
end
