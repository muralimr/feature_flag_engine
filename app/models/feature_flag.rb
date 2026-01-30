# feature flag model
class FeatureFlag < ApplicationRecord
  has_many :feature_overrides, dependent: :destroy

  validates :key, presence: true, uniqueness: true
end
