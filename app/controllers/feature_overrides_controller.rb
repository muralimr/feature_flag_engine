# feature override
class FeatureOverridesController < ApplicationController
  def create
    flag = FeatureFlag.find(params[:feature_flag_id])

    flag.feature_overrides.create!(
      override_type: params[:override_type],
      override_key: params[:override_key],
      enabled: params[:enabled]
    )

    redirect_to flag
  end

  def destroy
    override = FeatureOverride.find(params[:id])
    flag = override.feature_flag
    override.destroy

    redirect_to flag
  end
end
