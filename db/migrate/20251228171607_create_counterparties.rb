# db/migrate/20251228000500_create_counterparties.rb
class CreateCounterparties < ActiveRecord::Migration[8.0]
  def change
    create_table :counterparties do |t|
      t.references :company, null: false, foreign_key: true

      t.string :external_id
      t.string :kind, null: false

      t.string :name, null: false
      t.string :name_normalized

      t.string :siren
      t.string :siret
      t.string :vat_number

      t.string :address1
      t.string :address2
      t.string :zip
      t.string :city
      t.string :country, null: false, default: "FR"

      t.string :email
      t.string :phone

      t.jsonb :metadata, null: false, default: {}
      t.timestamps
    end

    add_index :counterparties, [:company_id, :external_id]
    add_index :counterparties, [:company_id, :siren]
    add_index :counterparties, [:company_id, :name_normalized]
    add_index :counterparties, :metadata, using: :gin
  end
end

