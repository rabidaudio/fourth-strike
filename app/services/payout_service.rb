# frozen_string_literal: true

# This service can be used to automatically mass-issue royalty
# payouts to Payees
module PayoutService
  extend self

  def send_due_payouts!(payees = Payee.all, note: nil, request_id: nil, payout_threshold: Payout.payout_at)
    payees_and_amounts = due_for_payouts(payees, payout_threshold)
    send_specific_payouts!(payees_and_amounts, note: note, request_id: request_id)
  end

  def send_specific_payouts!(payees_and_amounts, note: nil, request_id: nil)
    payout_data = payout_data(payees_and_amounts, note)
    return if payout_data.empty?

    now = payout_data.first[:paid_at]
    request_id ||= "#{now.strftime('%Y%m%d%H%M%S')}_#{SecureRandom.base64(6)}"

    batch_id = create!(payout_data, note, request_id)
    update_payouts!(batch_id)
    batch_id
  end

  private

  def client
    @client ||= PaypalApi.new
  end

  def create!(payout_data, note, request_id)
    # create the payouts and make the API call in a transaction, so that
    # if it succeeds we associate db ids into paypal, and if it fails
    # we rollback the payments
    ActiveRecord::Base.transaction do
      payouts = Payout.create!(payout_data)

      data = payouts.map { |p| payout_item_request(p) }
      res = client.send_batch_payouts!(data, request_id, note: note)
      case res['batch_header']['batch_status']
      when 'DENIED', 'CANCELED'
        raise StandardError, "Unable to process payouts: #{res}"
      end
      res['batch_header']['payout_batch_id']
    end
  end

  def update_payouts!(batch_id)
    # we lookup the transaction details outside of the db transaction
    # so that if the lookup fails, we've still recorded payouts
    res = client.get_batch_payout(batch_id)
    time_created = Time.zone.parse(res['batch_header']['time_created'])
    res['items'].each do |item|
      # NOTE: Paypal's batch payments charges fees to the sender (org),
      # not the recipient (payee), with no way to change this, and
      # fees are unpredictable (depending on location, currency, etc).
      # We *could* add the fee to the payout amount, effectively taking
      # it out of future royalties.
      fee = PaypalApi.deserialize_money(item['payout_item_fee']) || 0.to_money
      p = Payout.find(item['payout_item']['sender_item_id'])
      p.update!(
        paypal_batch_id: batch_id,
        paypal_transaction_id: item['transaction_id'],
        fee: fee,
        paid_at: time_created
      )
    end
  end

  def due_for_payouts(payees, payout_threshold)
    payees.not_org.find_each.map do |p|
      next if p.opted_out_of_royalties?
      next if p.paypal_account.blank?
      next unless p.balance >= payout_threshold

      [payee, p.balance]
    end.compact
  end

  def payout_data(payee_amounts, note)
    now = Time.zone.now
    payee_amounts.map do |p, amount|
      raise StandardError, "Payee #{p} opted out of royalties" if p.opted_out_of_royalties?
      raise StandardError, "Payee #{p} has no payment info" if p.paypal_account.blank?

      amount = payee.balance if amount.nil?
      raise StandardError, "Non-positive amount: #{amount.format}" unless amount.positive?

      { payee: p, amount: amount, note: note, paid_at: now }
    end
  end

  def payout_item_request(payout)
    {
      amount: PaypalApi.serialize_money(payout.amount.round),
      receiver: payout.payee.paypal_account,
      sender_item_id: payout.id,
      purpose: 'NON_GOODS_OR_SERVICES'
    }
  end
end
