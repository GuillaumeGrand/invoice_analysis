# db/migrate/20251228000400_create_companies.rb
class CreateCompanies < ActiveRecord::Migration[8.0]
  def change
    create_table :companies do |t|
      t.references :organization, foreign_key: true, null: true

      t.string :name, null: false
      t.string :siren
      t.string :vat_number

      t.string :address1
      t.string :address2
      t.string :zip
      t.string :city
      t.string :country, null: false, default: "FR"
      t.string :currency, null: false, default: "EUR"

      t.string :size_category, null: false
      t.timestamps
    end

    add_index :companies, :siren
    add_index :companies, [:organization_id, :name]
  end
end

