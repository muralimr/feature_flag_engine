# app/services/feature_flags/evaluator.rb
module FeatureFlags
  class Evaluator
    def initialize(flag, context)
      @flag = flag
      @context = context
    end

    def enabled?
      user_override || group_override || global_default
    end

    private

    def user_override
      return unless @context.user_id

      override(:user, @context.user_id)
    end

    def group_override
      Array(@context.group_ids).each do |group_id|
        value = override(:group, group_id)
        return value unless value.nil?
      end

      nil
    end

    def override(type, key)
      record = @flag.feature_overrides.find_by(
        override_type: type,
        override_key: key.to_s
      )
      record&.enabled
    end

    def global_default
      @flag.enabled
    end
  end
end
