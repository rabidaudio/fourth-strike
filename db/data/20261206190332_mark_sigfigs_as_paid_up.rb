# frozen_string_literal: true

class MarkSigfigsAsPaidUp < ActiveRecord::Migration[8.0]
  def up
    ActiveRecord::Base.transaction do
      sig_figs_products = Product.each_product.filter do |p|
        case p
        when Album, Merch
          p.artist_name == 'Sig Figs Collective'
        when Track
          p.album.artist_name == 'Sig Figs Collective'
        end
      end

      sigfigs_end = Date.parse('2023-06-13')
      # NOTE: about $12 in streaming royalties from iTunes since 2023 is owed out
      sigfigs_members = Rails.application.config.app_config['sig_figs']['splits'].keys.map do |name_fsn|
        _, fsn = HomeSheetReport.parse_payee(name_fsn)
        Payee.find_by!(fsn: fsn)
      end

      res = sigfigs_members.map do |payee|
        paid_before_end = payee.payouts.where(note: [
                                                'Imported from home sheet, unknown paypal transaction and date',
                                                'Internal merch order imported from home sheet. Unknown date'
                                              ]).sum_monetized(:amount)

        sigfigs_chits = []
        nonsigfigs_chits = []
        Chit.where(payee: payee).where(earned_at: ...sigfigs_end).find_each do |chit|
          if chit.product.in?(sig_figs_products)
            sigfigs_chits.push(chit)
          else
            nonsigfigs_chits.push(chit)
          end
        end
        sigfigs_earnings = sigfigs_chits.sum(&:earnings_usd).to_money
        nonsigfigs_earnings = nonsigfigs_chits.sum(&:earnings_usd).to_money
        { payee: payee, paid: paid_before_end, sigfigs_earnings: sigfigs_earnings,
          nonsigfigs_earnings: nonsigfigs_earnings }
      end
      res.each do |r|
        # for each person, create a Payout for their sigfigs amount on that date - already paid
        # if that amount is positive. This assumes all previous payouts where towards sigfigs and
        # not other things.
        settle_amount = r[:sigfigs_earnings] - r[:paid]
        next unless settle_amount.positive?

        Payout.create!(
          payee: r[:payee],
          amount: settle_amount.round,
          paid_at: sigfigs_end,
          note: 'Settlement of outstanding sigfigs dues was handled separately in 2023, ' \
                'this marks those earnings as paid.'
        )
      end
    end
  end

  def down
    ActiveRecord::Base.transaction do
      Payout.where!(
        note: 'Settlement of outstanding sigfigs dues was handled separately in 2023, ' \
              'this marks those earnings as paid.'
      ).find_each(&:destroy!)
    end
  end
end
