# frozen_string_literal: true

module Decidim
  module Demographics
    class DemographicsController < Decidim::Demographics::ApplicationController
      # i18n-tasks-use t('decidim.surveys.surveys.response.invalid')
      # i18n-tasks-use t('decidim.surveys.surveys.response.spam_detected')
      # i18n-tasks-use t('decidim.surveys.surveys.response.success')
      include Decidim::Forms::Concerns::HasQuestionnaire
      include Decidim::UserProfile

      helper_method :allow_editing_responses?

      def show
        @form = form(Decidim::Forms::QuestionnaireForm).from_model(questionnaire)
        @form.add_responses!(questionnaire:, session_token:, ip_hash:)
        @form.allow_editing_responses = true

        render template:
      end

      def enforce_permission_to_respond_questionnaire; end

      def template
        "decidim/demographics/demographics/show"
      end

      private

      def allow_editing_responses? = true

      def after_response_path = demographics_path

      def form_path = demographics_path

      def update_url = respond_demographics_path

      def allow_responses? = true

      def questionnaire_for = demographic

      def demographic
        @demographic ||= Decidim::Demographics::Demographic.where(organization: current_organization).first_or_create!
      end
    end
  end
end
