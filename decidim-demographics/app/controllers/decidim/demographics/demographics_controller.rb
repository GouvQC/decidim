# frozen_string_literal: true

module Decidim
  module Demographics
    class DemographicsController < Decidim::Demographics::ApplicationController
      # i18n-tasks-use t('decidim.surveys.surveys.response.invalid')
      # i18n-tasks-use t('decidim.surveys.surveys.response.spam_detected')
      # i18n-tasks-use t('decidim.surveys.surveys.response.success')
      include Decidim::Forms::Concerns::HasQuestionnaire
      include Decidim::UserProfile

      def show
        @form = form(Decidim::Forms::QuestionnaireForm).from_model(questionnaire)
        @form.add_responses!(questionnaire:, session_token:, ip_hash:)
        @form.allow_editing_responses = true

        render template: "decidim/demographics/demographics/show"
      end

      private

      def form_path
        "/"
      end

      def update_url
        "/"
      end

      def allow_responses?
        true
      end

      def questionnaire_for
        demographic
      end

      def demographic
        @demographic ||= Decidim::Demographics::Demographic.where(organization: current_organization).first_or_create!
      end
    end
  end
end
