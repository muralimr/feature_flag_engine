# feature flag service
class FeatureFlagService
  class FeatureNotFound < StandardError; end

  def self.enabled?(key:, user_id: nil, group_ids: [])
    flag = FeatureFlag.find_by(key: key)
    raise FeatureNotFound, "Feature not found: #{key}" unless flag

    # User override
    if user_id
      override = flag.feature_overrides.find_by(
        override_type: :user,
        override_key: user_id.to_s
      )
      return override.enabled if override
    end

    #  Group override
    if group_ids.any?
      override = flag.feature_overrides.find_by(
        override_type: :group,
        override_key: group_ids.map(&:to_s)
      )
      return override.enabled if override
    end

    # Global default
    flag.enabled
  end
end
