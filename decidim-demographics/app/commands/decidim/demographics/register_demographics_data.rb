# frozen_string_literal: true

module Decidim
  module Demographics
    class RegisterDemographicsData < Decidim::Command
      def initialize(demographic, form)
        @demographic = demographic
        @form = form
      end

      def call
        return broadcast(:invalid) if form.invalid?

        transaction do
          persist_demographics
        end

        broadcast(:ok)
      rescue ActiveRecord::RecordInvalid, ActiveRecord::RecordNotUnique
        broadcast(:invalid)
      end

      attr_reader :form, :demographic

      def persist_demographics
        demographic.data = {}
        form.attributes.map do |k, v|
          next if v.blank?

          demographic.data[k] = Decidim::AttributeEncryptor.encrypt(v)
        end
        demographic.save!
      end
    end
  end
end
