# # spec/services/feature_flags/evaluator_spec.rb
# require "rails_helper"
# require "ostruct" 
# RSpec.describe FeatureFlags::Evaluator do
#   let(:flag) { FeatureFlag.create!(key: "test", enabled: false) }
 

#   it "falls back to global default" do
#     evaluator = described_class.new(flag, OpenStruct.new)
#     expect(evaluator.enabled?).to be false
#   end

#   it "respects user override" do
#     flag.feature_overrides.create!(
#       override_type: :user,
#       override_key: "1",
#       enabled: true
#     )

#     context = OpenStruct.new(user_id: 1)
#     evaluator = described_class.new(flag, context)

#     expect(evaluator.enabled?).to be true
#   end

#   it "user override wins over group override" do
#     flag.feature_overrides.create!(
#       override_type: :group,
#       override_key: "admins",
#       enabled: false
#     )

#     flag.feature_overrides.create!(
#       override_type: :user,
#       override_key: "1",
#       enabled: true
#     )

#     context = OpenStruct.new(user_id: 1, group_ids: ["admins"])
#     evaluator = described_class.new(flag, context)

#     expect(evaluator.enabled?).to be true
#   end

#   describe "#enabled?" do
#     context "when no overrides exist" do
#       it "returns the global default" do
#         context = FeatureFlags::Context.new
#         evaluator = described_class.new(flag, context)

#         expect(evaluator.enabled?).to be false
#       end
#     end

#     context "when a user override exists" do
#       before do
#         flag.feature_overrides.create!(
#           override_type: :user,
#           override_key: "42",
#           enabled: true
#         )
#       end

#       it "returns true for that user" do
#         context = FeatureFlags::Context.new(user_id: 42)
#         evaluator = described_class.new(flag, context)

#         expect(evaluator.enabled?).to be true
#       end

#       it "returns global default for other users" do
#         context = FeatureFlags::Context.new(user_id: 1)
#         evaluator = described_class.new(flag, context)

#         expect(evaluator.enabled?).to be false
#       end
#     end

#     context "when a group override exists" do
#       before do
#         flag.feature_overrides.create!(
#           override_type: :group,
#           override_key: "admins",
#           enabled: true
#         )
#       end

#       it "returns true for a user in that group" do
#         context = FeatureFlags::Context.new(user_id: 10, group_ids: ["admins"])
#         evaluator = described_class.new(flag, context)

#         expect(evaluator.enabled?).to be true
#       end

#       it "returns global default for users not in the group" do
#         context = FeatureFlags::Context.new(user_id: 10, group_ids: ["guests"])
#         evaluator = described_class.new(flag, context)

#         expect(evaluator.enabled?).to be false
#       end
#     end

#     context "when both user and group overrides exist" do
#       before do
#         flag.feature_overrides.create!(
#           override_type: :user,
#           override_key: "1",
#           enabled: true
#         )
#         flag.feature_overrides.create!(
#           override_type: :group,
#           override_key: "admins",
#           enabled: false
#         )
#       end

#       it "prefers user override over group override" do
#         context = FeatureFlags::Context.new(user_id: 1, group_ids: ["admins"])
#         evaluator = described_class.new(flag, context)

#         expect(evaluator.enabled?).to be true
#       end

#       it "uses group override if no user override" do
#         context = FeatureFlags::Context.new(user_id: 2, group_ids: ["admins"])
#         evaluator = described_class.new(flag, context)

#         expect(evaluator.enabled?).to be false
#       end
#     end

#     context "edge cases" do
#       it "works when user_id and group_ids are nil" do
#         context = FeatureFlags::Context.new(user_id: nil, group_ids: nil)
#         evaluator = described_class.new(flag, context)

#         expect(evaluator.enabled?).to eq(flag.enabled)
#       end

#       it "works with empty group_ids array" do
#         context = FeatureFlags::Context.new(user_id: nil, group_ids: [])
#         evaluator = described_class.new(flag, context)

#         expect(evaluator.enabled?).to eq(flag.enabled)
#       end
#     end
#   end




#   describe "#enabled?" do
#     context "no overrides" do
#       it "returns global default" do
#         ctx = FeatureFlags::Context.new
#         expect(described_class.new(flag, ctx).enabled?).to be false
#       end
#     end

#     context "user override exists" do
#       before { flag.feature_overrides.create!(override_type: :user, override_key: "1", enabled: true) }

#       it "returns true for that user" do
#         ctx = FeatureFlags::Context.new(user_id: 1)
#         expect(described_class.new(flag, ctx).enabled?).to be true
#       end

#       it "returns global default for other users" do
#         ctx = FeatureFlags::Context.new(user_id: 2)
#         expect(described_class.new(flag, ctx).enabled?).to be false
#       end
#     end

#     context "group override exists" do
#       before { flag.feature_overrides.create!(override_type: :group, override_key: "admins", enabled: true) }

#       it "returns true for user in group" do
#         ctx = FeatureFlags::Context.new(group_ids: ["admins"])
#         expect(described_class.new(flag, ctx).enabled?).to be true
#       end

#       it "returns global default for users not in group" do
#         ctx = FeatureFlags::Context.new(group_ids: ["guests"])
#         expect(described_class.new(flag, ctx).enabled?).to be false
#       end
#     end

#     context "user and group override exist" do
#       before do
#         flag.feature_overrides.create!(override_type: :user, override_key: "1", enabled: true)
#         flag.feature_overrides.create!(override_type: :group, override_key: "admins", enabled: false)
#       end

#       it "prefers user override over group" do
#         ctx = FeatureFlags::Context.new(user_id: 1, group_ids: ["admins"])
#         expect(described_class.new(flag, ctx).enabled?).to be true
#       end

#       it "uses group override if no user override" do
#         ctx = FeatureFlags::Context.new(user_id: 2, group_ids: ["admins"])
#         expect(described_class.new(flag, ctx).enabled?).to be false
#       end
#     end

#     context "edge cases" do
#       it "works with nil user and group_ids" do
#         ctx = FeatureFlags::Context.new(user_id: nil, group_ids: nil)
#         expect(described_class.new(flag, ctx).enabled?).to eq(flag.enabled)
#       end

#       it "works with empty group_ids" do
#         ctx = FeatureFlags::Context.new(user_id: nil, group_ids: [])
#         expect(described_class.new(flag, ctx).enabled?).to eq(flag.enabled)
#       end
#     end
#   end
# end

# spec/services/feature_flags/evaluator_spec.rb
require "rails_helper"

RSpec.describe FeatureFlags::Evaluator do
  let(:flag) { FeatureFlag.create!(key: "test_flag", enabled: false) }

  describe "#enabled?" do
    context "no overrides exist" do
      it "returns global default" do
        context = FeatureFlags::Context.new
        evaluator = described_class.new(flag, context)
        expect(evaluator.enabled?).to eq(flag.enabled)
      end
    end

    context "user override exists" do
      before do
        flag.feature_overrides.create!(override_type: :user, override_key: "42", enabled: true)
      end

      it "returns true for the user override" do
        context = FeatureFlags::Context.new(user_id: 42)
        evaluator = described_class.new(flag, context)
        expect(evaluator.enabled?).to be true
      end

      it "returns global default for other users" do
        context = FeatureFlags::Context.new(user_id: 1)
        evaluator = described_class.new(flag, context)
        expect(evaluator.enabled?).to eq(flag.enabled)
      end
    end

    context "group override exists" do
      before do
        flag.feature_overrides.create!(override_type: :group, override_key: "admins", enabled: true)
      end

      it "returns true for a user in the group" do
        context = FeatureFlags::Context.new(group_ids: ["admins"])
        evaluator = described_class.new(flag, context)
        expect(evaluator.enabled?).to be true
      end

      it "returns global default for a user not in the group" do
        context = FeatureFlags::Context.new(group_ids: ["guests"])
        evaluator = described_class.new(flag, context)
        expect(evaluator.enabled?).to eq(flag.enabled)
      end
    end

    context "both user and group override exist" do
      before do
        flag.feature_overrides.create!(override_type: :user, override_key: "1", enabled: true)
        flag.feature_overrides.create!(override_type: :group, override_key: "admins", enabled: false)
      end

      it "prefers user override over group override" do
        context = FeatureFlags::Context.new(user_id: 1, group_ids: ["admins"])
        evaluator = described_class.new(flag, context)
        expect(evaluator.enabled?).to be true
      end

      it "uses group override if no user override" do
        context = FeatureFlags::Context.new(user_id: 2, group_ids: ["admins"])
        evaluator = described_class.new(flag, context)
        expect(evaluator.enabled?).to be false
      end
    end

    context "multiple groups with some overrides" do
      before do
        flag.feature_overrides.create!(override_type: :group, override_key: "admins", enabled: false)
        flag.feature_overrides.create!(override_type: :group, override_key: "beta", enabled: true)
      end

      it "returns the first matching group override" do
        context = FeatureFlags::Context.new(group_ids: ["beta", "admins"])
        evaluator = described_class.new(flag, context)
        expect(evaluator.enabled?).to be true
      end

      it "returns nil if no group override matches and global default is false" do
        context = FeatureFlags::Context.new(group_ids: ["guests"])
        evaluator = described_class.new(flag, context)
        expect(evaluator.enabled?).to eq(flag.enabled)
      end
    end

    context "edge cases" do
      it "works when user_id and group_ids are nil" do
        context = FeatureFlags::Context.new(user_id: nil, group_ids: nil)
        evaluator = described_class.new(flag, context)
        expect(evaluator.enabled?).to eq(flag.enabled)
      end

      it "works with empty group_ids array" do
        context = FeatureFlags::Context.new(user_id: nil, group_ids: [])
        evaluator = described_class.new(flag, context)
        expect(evaluator.enabled?).to eq(flag.enabled)
      end
    end
  end
end

