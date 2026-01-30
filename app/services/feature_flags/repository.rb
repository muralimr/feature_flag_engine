# app/services/feature_flags/repository.rb
# module FeatureFlags
#   class Repository
#     def self.fetch!(key)
#       FeatureFlag.find_by(key: key) ||
#         raise(Errors::FeatureNotFound.new(key))
#     end
#   end
# end

module FeatureFlags
  class Repository
    def self.fetch(key)
      FeatureFlag.find_by!(key: key)
    end
  end
end