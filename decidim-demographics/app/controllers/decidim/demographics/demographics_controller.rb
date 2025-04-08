# frozen_string_literal: true

module Decidim
  module Demographics
    class DemographicsController < Decidim::Demographics::ApplicationController
      include Decidim::UserProfile

      def show
        enforce_permission_to :update, :user, current_user: current_user

        @form = demographics_form.from_model(demographics_data)
      end

      def update
        enforce_permission_to :update, :user, current_user: current_user

        @form = demographics_form.from_params(params)

        Decidim::Demographics::RegisterDemographicsData.call(demographics_data, @form) do
          on(:ok) do
            flash[:notice] = t("data.update.success", scope: "decidim.demographics")
            redirect_to demographics_engine.demographics_path
          end
          on(:invalid) do
            flash.now[:alert] = I18n.t("data.update.error", scope: "decidim.demographics")
            redirect_to demographics_engine.demographics_path
          end
        end
      end

      def destroy
        enforce_permission_to :update, :user, current_user: current_user

        flash[:notice] = t("data.destroy.success", scope: "decidim.demographics") if demographics_data.destroy
        redirect_to demographics_engine.demographics_path
      end

      protected

      def demographics_data
        @demographics_data || Decidim::Demographics::Demographic.where(user: current_user).first_or_initialize(data: {})
      end

      def demographics_form
        form(Decidim::Demographics::DemographicsForm)
      end
    end
  end
end
