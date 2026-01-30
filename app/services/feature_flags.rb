module FeatureFlags
  def self.enabled?(key:, user_id: nil, group_ids: [])
    flag = Repository.fetch!(key)
    context = Context.new(user_id:, group_ids:)

    Evaluator.new(flag, context).enabled?
  end
end