# frozen_string_literal: true

class AddFeeToPayout < ActiveRecord::Migration[8.0]
  def change
    add_monetize :payouts, :fee
    add_column :payouts, :paypal_batch_id, :string
  end
end
