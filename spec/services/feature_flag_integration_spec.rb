RSpec.describe "FeatureFlags end-to-end" do
  let!(:flag) { FeatureFlag.create!(key: "test_flag", enabled: false) }

  it "returns true for user override and falls back correctly" do
    flag.feature_overrides.create!(override_type: :user, override_key: "42", enabled: true)

    context = FeatureFlags::Context.new(user_id: 42)
    evaluator = FeatureFlags::Evaluator.new(flag, context)
    expect(evaluator.enabled?).to be true

    context2 = FeatureFlags::Context.new(user_id: 1)
    evaluator2 = FeatureFlags::Evaluator.new(flag, context2)
    expect(evaluator2.enabled?).to be false
  end
end