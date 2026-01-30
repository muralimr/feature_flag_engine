# spec/models/feature_flag_spec.rb
require "rails_helper"

RSpec.describe FeatureFlag, type: :model do

  it { should validate_presence_of(:key) }
  it { should validate_uniqueness_of(:key) }

  it "allows creating with description" do
    flag = FeatureFlag.create!(key: "flag1", enabled: false, description: "desc")
    expect(flag.description).to eq("desc")
  end

  it "defaults enabled to false if not provided" do
    flag = FeatureFlag.create!(key: "flag2")
    expect(flag.enabled).to eq(false)
  end
end
