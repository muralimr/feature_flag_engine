# feature flags controller
class FeatureFlagsController < ApplicationController
  def index
    @feature_flags = FeatureFlag.all
  end

  def show
    @feature_flag = FeatureFlag.find(params[:id])
  end

  def new
    @feature_flag = FeatureFlag.new
  end

  def create
    @feature_flag = FeatureFlag.new(feature_flag_params)
    if @feature_flag.save
      redirect_to @feature_flag
    else
      render :new
    end
  end

  def edit
    @feature_flag = FeatureFlag.find(params[:id])
  end

  def update
    @feature_flag = FeatureFlag.find(params[:id])
    if @feature_flag.update(feature_flag_params)
      redirect_to @feature_flag
    else
      render :edit
    end
  end

  private

  def feature_flag_params
    params.require(:feature_flag)
          .permit(:key, :enabled, :description)
  end
end
