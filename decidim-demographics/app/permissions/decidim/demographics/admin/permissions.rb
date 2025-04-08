# frozen_string_literal: true

module Decidim
  module Demographics
    module Admin
      class Permissions < Decidim::DefaultPermissions
        def permissions
          allow!
          permission_action
        end
      end
    end
  end
end
