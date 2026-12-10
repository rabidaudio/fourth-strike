# frozen_string_literal: true

# A product that has a weighted royalty distribution attached.
module Product
  extend ActiveSupport::Concern

  included do |base|
    base.has_many :splits, as: :product, dependent: :destroy

    base.has_many :payees, through: :splits

    # Too many split objects can create some performance problems, since
    # computations happen in memory rather than in the database. So set
    # a limit to an arbitrary but sufficiently high amount.
    # Can be increased if needed.
    base.validates :splits, length: { maximum: 50 }

    base.has_many :chits, as: :product, dependent: :destroy

    base.has_many :bandcamp_sales, as: :product, dependent: :nullify
    base.has_many :bandcamp_pledges, as: :product, dependent: :nullify
    base.has_many :distrokid_sales, as: :product, dependent: :nullify
    base.has_many :iam8bit_sales, as: :product, dependent: :nullify
    base.has_many :patreon_sales, as: :product, dependent: :nullify

    base.scope :without_splits, -> { where.missing(:splits) }
  end

  def self.each_product(&block)
    Enumerator.new do |yielder|
      [Album, Track, Merch].each do |c|
        c.find_each { |v| yielder << v }
      end
    end.tap do |e| # rubocop:disable Style/MultilineBlockChain
      e.each(&block) if block_given?
    end
  end

  def each_sale(&block)
    Enumerator.new do |yielder|
      [bandcamp_sales,
       bandcamp_pledges,
       distrokid_sales,
       iam8bit_sales, patreon_sales].each do |c|
        c.find_each { |v| yielder << v }
      end
    end.tap do |e| # rubocop:disable Style/MultilineBlockChain
      e.each(&block) if block_given?
    end
  end

  # Returns a hash mapping payees to a fractional split of funds (0,1]
  def weighted_distribution
    parts = splits.includes(:payee).each_with_object({}) do |split, hash|
      hash[split.payee] ||= 0
      hash[split.payee] += split.value
    end
    sum = parts.values.sum.to_f
    parts.transform_values { |v| v / sum }
  end

  # Given an amount of money to be distributed, weight it across the distribution.
  # Returns a hash mapping payees to Money objects.
  def payout_amounts(money)
    weighted_distribution.transform_values { |weight| weight * money }
  end
end
