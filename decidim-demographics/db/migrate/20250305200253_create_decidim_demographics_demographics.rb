# frozen_string_literal: true

class CreateDecidimDemographicsDemographics < ActiveRecord::Migration[5.2]
  def change
    create_table :decidim_demographics_demographics do |t|
      t.belongs_to :decidim_user, index: true, foreign_key: true, null: false
      t.jsonb :data, default: {}

      t.timestamps
    end
  end
end
