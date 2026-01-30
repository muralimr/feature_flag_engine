# spec/services/feature_flags/repository_spec.rb
require "rails_helper"

RSpec.describe FeatureFlags::Repository do
  let!(:flag) { FeatureFlag.create!(key: "my_flag", enabled: true) }

  describe ".fetch" do
    it "returns the correct flag" do
      expect(described_class.fetch("my_flag")).to eq(flag)
    end

    it "raises error if flag not found" do
      expect { described_class.fetch("not_found") }.to raise_error(ActiveRecord::RecordNotFound)
    end
  end
end
