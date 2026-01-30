# spec/models/feature_override_spec.rb
require "rails_helper"

RSpec.describe FeatureOverride, type: :model do
  let!(:flag) { FeatureFlag.create!(key: "flag", enabled: false) }

  it "validates presence of override_type and override_key" do
    override = flag.feature_overrides.build(enabled: true)
    expect(override.valid?).to be false
  end

  it "can create user override" do
    override = flag.feature_overrides.create!(override_type: :user, override_key: "1", enabled: true)
    expect(flag.feature_overrides.count).to eq(1)
  end
end
