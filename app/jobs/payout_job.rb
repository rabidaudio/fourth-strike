# frozen_string_literal: true

# Issue payouts to all owed Payees above the threshold
class PayoutJob < ApplicationJob
  queue_as :default

  def perform(note)
    PayoutService.send_due_payouts!(note: note)
  end
end
