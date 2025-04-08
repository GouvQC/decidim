# frozen_string_literal: true

module Decidim
  module Demographics
    # This is the engine that runs on the public interface of `decidim-debates`.
    # It mostly handles rendering the created debate associated to a participatory
    # process.
    class AdminEngine < ::Rails::Engine
      isolate_namespace Decidim::Demographics::Admin

      paths["db/migrate"] = nil
      paths["lib/tasks"] = nil

      routes do
        resources :demographics do
          collection do
            namespace :questions do
              get :edit_questions
              patch :update_questions
              get :edit
              patch :update
            end

            namespace :settings do
              get :edit
              patch :update
            end
          end
        end
      end

      initializer "decidim_admin_demographics.register_admin" do
        Decidim::Admin::Engine.routes do
          mount Decidim::Demographics::AdminEngine => "/", :as => :decidim_admin_demographics
        end
      end

      initializer "decidim_admin_demographics.user_menu" do
        Decidim.menu :admin_settings_menu do |menu|
          menu.add_item :demographics,
                        I18n.t("menu.demographics", scope: "decidim.admin"),
                        decidim_admin_demographics.edit_settings_demographics_path,
                        position: 1.8,
                        icon_name: "team-line",
                        if: allowed_to?(:update, :organization, organization: current_organization)
        end
      end

      initializer "decidim_admin_demographics.menu" do
        Decidim.menu :admin_demographics_menu do |menu|
          responses_count = @survey.nil? ? 0 : Decidim::Forms::QuestionnaireParticipants.new(@survey.questionnaire).count_participants
          responses_caption = I18n.t("responses", scope: "decidim.admin.menu.surveys_menu")
          responses_caption += content_tag(:span, responses_count, class: "component-counter")

          menu.add_item :survey_settings_edit,
                        I18n.t("settings", scope: "decidim.admin.menu.surveys_menu"),
                        decidim_admin_demographics.edit_settings_demographics_path,
                        icon_name: "settings-4-line"

          menu.add_item :survey_questions_edit,
                        I18n.t("questions", scope: "decidim.admin.menu.surveys_menu"),
                        decidim_admin_demographics.edit_settings_demographics_path,
                        icon_name: "question-answer-line"

          # menu.add_item :survey_responses_view,
          #               responses_caption.html_safe,
          #               @survey.nil? ? "#" : Decidim::EngineRouter.admin_proxy(@survey.component).survey_responses_path(@survey),
          #               icon_name: "draft-line"

        end
      end

      def load_seed
        nil
      end
    end
  end
end
