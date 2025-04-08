# frozen_string_literal: true

module Decidim
  module Demographics
    # This class holds a Form to create/update meetings for Participants and UserGroups.
    class DemographicsForm < Decidim::Form
      mimic :demographic

      attribute :gender, String
      attribute :age, String
      attribute :zip, String

      def map_model(model)
        (model.data || []).to_h.map do |k, v|
          self[k.to_sym] = Decidim::AttributeEncryptor.decrypt(v)
        end
      end
    end
  end
end
