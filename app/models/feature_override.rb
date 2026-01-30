# feature override model
class FeatureOverride < ApplicationRecord
  belongs_to :feature_flag

  enum :override_type, { user: 0, group: 1 }, prefix: true

  validates :override_key, presence: true
  validates :enabled, inclusion: { in: [true, false] }
end
