module Api
  module V1
    class SurveysController < ApplicationController
      before_action :set_survey, only: [:show, :update, :destroy]

      def index
        render json: Survey.all
      end

      def show
        render json: @survey
      end

      def create
        survey = Survey.new(survey_params)
        if survey.save
          render json: survey, status: :created
        else
          render json: survey.errors, status: :unprocessable_entity
        end
      end

      def update
        if @survey.update(survey_params)
          render json: @survey
        else
          render json: @survey.errors, status: :unprocessable_entity
        end
      end

      def destroy
        @survey.destroy
        head :no_content
      end

      private

      def set_survey
        @survey = Survey.find(params[:id])
      end

      def survey_params
        params.require(:survey).permit(:title, :distribution_mode, :participant_count, :user_id, :scale_id)
      end
    end
  end
end
