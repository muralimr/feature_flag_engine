class AddFeatureFlagIndex < ActiveRecord::Migration[8.0]
  def change
  end
  add_index :feature_flags, :key, unique: true
end
