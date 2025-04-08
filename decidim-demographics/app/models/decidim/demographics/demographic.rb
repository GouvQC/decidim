# frozen_string_literal: true

module Decidim
  module Demographics
    class Demographic < ApplicationRecord
      belongs_to :user, foreign_key: :decidim_user_id, class_name: "Decidim::User"

      AVAILABLE_GENDERS = %w(man woman non_binary no_answer_preferred).freeze
      AGE_GROUPS = ["15-24", "25-39", "40-54", "55-69", "70+", "no_answer_preferred"].freeze

      def self.data_fields
        %w(
          gender
          age
          zip
        )
      end

      data_fields.each do |field|
        define_method(field) do
          Decidim::AttributeEncryptor.decrypt(data[__method__.to_s]) || ""
        end
      end
    end
  end
end
