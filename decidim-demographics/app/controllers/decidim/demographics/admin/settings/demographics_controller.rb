# frozen_string_literal: true


module Decidim
  module Demographics
    module Admin
      module Settings
        class DemographicsController < Decidim::Demographics::Admin::ApplicationController
          def edit
            enforce_permission_to(:update, :demographics)

            @form = form(Admin::DemographicsSettingsForm).from_model(demographic)
          end

          def update
            enforce_permission_to(:update, :demographics)

            @form = form(Admin::DemographicsSettingsForm).from_params(params)

            Admin::UpdateDemographicsSettings.call(@form, current_user) do
              on(:ok) do
                flash[:notice] = I18n.t("update.success", scope: "decidim.demographics.admin.settings")
                redirect_to decidim_admin_demographics.edit_settings_demographics_path
              end

              on(:invalid) do
                flash.now[:alert] = I18n.t("update.invalid", scope: "decidim.demographics.admin.settings")
                render action: "edit"
              end
            end
          end

          private

          def demographic
            @demographic ||= Decidim::Demographics::Demographic.where(organization: current_organization).first_or_create!
          end
        end

      end
    end
  end
end
