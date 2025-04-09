# frozen_string_literal: true

module Decidim
  module Demographics
    module Admin
      class ResponsesController < Admin::ApplicationController
        include Decidim::Forms::Admin::Concerns::HasQuestionnaireResponses
        helper_method :questionnaire_for, :questionnaire

        def index
          enforce_permission_to :index, :demographics_responses

          @query = paginate(collection)
          @participants = participants(@query)
          @total = questionnaire.count_participants
          @survey = questionnaire_for

          render template: "decidim/demographics/admin/responses/index"
        end
        #
        # def show
        #   enforce_permission_to :show, :questionnaire_responses
        #
        #   @participant = participant(participants_query.participant(params[:id]))
        #
        #   render template: "decidim/surveys/admin/responses/show"
        # end

        def questionnaire_for
          demographic
        end

        #
        # def questionnaire_export_response_url(id)
        #   Decidim::EngineRouter.admin_proxy(questionnaire_for.component).export_response_survey_response_path(questionnaire_for, id:)
        # end

        def questionnaire_url
          edit_questions_questions_path
        end
        #
        # # Specify where to redirect after exporting a user response
        # def questionnaire_participant_responses_url(id)
        #   Decidim::EngineRouter.admin_proxy(questionnaire_for.component).survey_response_path(questionnaire_for, id:)
        # end
        #
        # def questionnaire_participants_url
        #   Decidim::EngineRouter.admin_proxy(questionnaire_for.component).survey_responses_path(questionnaire_for)
        # end
        #
        # private
        #
        # def questionnaire
        #   @questionnaire ||= Decidim::Forms::Questionnaire.find_by(questionnaire_for:)
        # end
        #
        # def participants_query
        #   Decidim::Forms::QuestionnaireParticipants.new(questionnaire)
        # end
        #
        # def collection
        #   @collection ||= participants_query.participants
        # end
        #
        # def participant(response)
        #   Decidim::Forms::Admin::QuestionnaireParticipantPresenter.new(participant: response)
        # end
        #
        # def participants(query)
        #   query.map { |response| participant(response) }
        # end
      end
    end
  end
end
