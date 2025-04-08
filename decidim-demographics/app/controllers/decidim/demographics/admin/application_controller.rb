# frozen_string_literal: true

module Decidim
  module Demographics
    module Admin
      # This controller is the abstract class from which all other controllers of
      # this engine inherit.
      #
      # Note that it inherits from `Decidim::Components::BaseController`, which
      # override its layout and provide all kinds of useful methods.
      class ApplicationController < Decidim::Admin::ApplicationController
        register_permissions(::Decidim::Demographics::Admin::ApplicationController,
                             ::Decidim::Demographics::Admin::Permissions,
                             ::Decidim::Admin::Permissions)


        layout "decidim/admin/settings"

        add_breadcrumb_item_from_menu :admin_settings_menu

        def index

        end

        private

        def permission_class_chain
          ::Decidim.permissions_registry.chain_for(::Decidim::Demographics::Admin::ApplicationController)
        end

      end
    end
  end
end
