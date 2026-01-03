# db/migrate/20251228000800_create_validation_issues.rb
class CreateValidationIssues < ActiveRecord::Migration[8.0]
  def change
    create_table :validation_issues do |t|
      t.references :company, null: false, foreign_key: true

      t.string :subject_type, null: false # Counterparty/Invoice/Company/ImportBatch
      t.bigint :subject_id

      t.string :code, null: false
      t.string :severity, null: false, default: "major" # blocking/major/minor/info

      t.string :message, null: false
      t.jsonb :payload, null: false, default: {}

      t.string :status, null: false, default: "open" # open/resolved/ignored
      t.datetime :resolved_at
      t.references :resolved_by, foreign_key: { to_table: :users }, null: true

      t.timestamps
    end

    add_index :validation_issues, [:company_id, :status, :severity]
    add_index :validation_issues, [:company_id, :code]
    add_index :validation_issues, [:subject_type, :subject_id]
    add_index :validation_issues, :payload, using: :gin
  end
end

