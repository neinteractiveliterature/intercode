# frozen_string_literal: true
class AddRankedChoiceMaxTotalSignupsToConventions < ActiveRecord::Migration[8.1]
  def change
    add_column :conventions, :ranked_choice_max_total_signups, :integer
  end
end
