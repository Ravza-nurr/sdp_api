module Api
  module V1
    class AnalysisReportsController < ApplicationController
      before_action :set_report, only: [:show, :destroy]

      def index
        render json: AnalysisReport.all
      end

      def show
        render json: @report
      end

      def create
        report = AnalysisReport.new(report_params)
        if report.save
          render json: report, status: :created
        else
          render json: report.errors, status: :unprocessable_entity
        end
      end

      def destroy
        @report.destroy
        head :no_content
      end

      private

      def set_report
        @report = AnalysisReport.find(params[:id])
      end

      def report_params
        params.require(:analysis_report).permit(:report_type, :result_json, :scale_id, :user_id)
      end
    end
  end
end
