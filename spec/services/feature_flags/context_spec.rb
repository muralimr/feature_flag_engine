# spec/services/feature_flags/context_spec.rb
require "rails_helper"

RSpec.describe FeatureFlags::Context do
  it "accepts nil user_id and group_ids" do
    context = described_class.new
    expect(context.user_id).to be_nil
    expect(context.group_ids).to eq([])
  end

  it "converts single group_id to array" do
    context = described_class.new(group_ids: "admins")
    expect(context.group_ids).to eq(["admins"])
  end

  it "removes nil values from group_ids" do
    context = described_class.new(group_ids: ["admins", nil])
    expect(context.group_ids).to eq(["admins"])
  end
end
