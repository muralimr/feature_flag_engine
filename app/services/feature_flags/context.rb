# app/services/feature_flags/context.rb
module FeatureFlags
  class Context
    attr_reader :user_id, :group_ids

    def initialize(user_id: nil, group_ids: [])
      @user_id = user_id
      @group_ids = Array(group_ids).compact
    end
  end
end
