module Api
  module V1
    class ScalesController < ApplicationController
      before_action :set_scale, only: [:show, :update, :destroy]

      def index
        render json: Scale.all
      end

      def show
        render json: @scale
      end

      def create
        scale = Scale.new(scale_params)
        if scale.save
          render json: scale, status: :created
        else
          render json: scale.errors, status: :unprocessable_entity
        end
      end

      def update
        if @scale.update(scale_params)
          render json: @scale
        else
          render json: @scale.errors, status: :unprocessable_entity
        end
      end

      def destroy
        @scale.destroy
        head :no_content
      end

      private

      def set_scale
        @scale = Scale.find(params[:id])
      end

      def scale_params
        params.require(:scale).permit(:title, :description, :version, :doi_code, :status, :user_id)
      end
    end
  end
end
