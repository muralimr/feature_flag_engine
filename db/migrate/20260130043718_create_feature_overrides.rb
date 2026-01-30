class CreateFeatureOverrides < ActiveRecord::Migration[8.0]
  def change
    create_table :feature_overrides do |t|
      t.references :feature_flag, null: false, foreign_key: true
      t.integer :override_type, null: false
      t.string  :override_key, null: false
      t.boolean :enabled, null: false

      t.timestamps
    end

    add_index :feature_overrides, [:feature_flag_id, :override_type, :override_key], unique: true, name: "index_unique_feature_overrides"
  end
end
