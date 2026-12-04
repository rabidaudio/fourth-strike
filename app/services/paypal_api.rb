# frozen_string_literal: true

# As Paypal's ruby SDK is pretty limited in API coverage, we build our own
# interface around the httprb library.
class PaypalApi
  class Error < StandardError; end

  def initialize(sandbox: !Rails.env.production?)
    @client_id = ENV.fetch('PAYPAL_CLIENT_ID', Rails.application.credentials.dig(:paypal, :client_id))
    @client_secret = ENV.fetch('PAYPAL_CLIENT_SECRET', Rails.application.credentials.dig(:paypal, :client_secret))
    @sandbox = sandbox
  end

  def base_url
    @sandbox ? 'https://api-m.sandbox.paypal.com' : 'https://api-m.paypal.com'
  end

  def send_batch_payouts!(payouts, request_id, note: nil, email_subject: nil, email_message: nil)
    post!('/v1/payments/payouts',
          body: {
            sender_batch_header: {
              sender_batch_id: request_id,
              recipient_type: 'EMAIL',
              email_subject: email_subject,
              email_message: email_message,
              note: note
            }.compact,
            items: payouts
          })
  end

  def get_batch_payout(batch_id)
    get("/v1/payments/payouts/#{batch_id}")
  end

  def self.serialize_money(_money)
    {
      currency: payout.amount.currency.iso_code,
      value: payout.amount.to_f
    }
  end

  def self.deserialize_money(json)
    return nil if json.blank?

    json['value'].to_money(json['currency'])
  end

  private

  def access_token
    @token ||= request_access_token!
    if @token[:expires_at] < Time.zone.now
      @token = nil
      return access_token # refresh
    end
    @token[:token]
  end

  def get(path, headers: {}, **opts)
    headers = {
      'Content-Type' => 'application/json',
      'Accept' => 'application/json',
      'Accept-Language' => 'en_US',
      'Authorization' => "Bearer #{access_token}"
    }.merge(headers)
    res = HTTP.headers(headers).get("#{base_url}#{path}", opts)
    raise PaypalApi::Error, "Request error: #{path} [#{res.status}] #{res.body}" if res.status >= 400

    JSON.parse(res.body)
  end

  def post!(path, body: nil, headers: {}, **opts)
    body = JSON.generate(body) if body.present? && body.is_a?(Hash)
    headers = {
      'Content-Type' => 'application/json',
      'Accept' => 'application/json',
      'Accept-Language' => 'en_US',
      'Authorization' => "Bearer #{access_token}"
    }.merge(headers)
    res = HTTP.headers(headers).post("#{base_url}#{path}", { body: body }.merge(opts))
    raise PaypalApi::Error, "Request error: #{path} [#{res.status}] #{res.body}" if res.status >= 400

    JSON.parse(res.body)
  end

  def request_access_token!
    res = HTTP
          .basic_auth({ user: @client_id, pass: @client_secret })
          .headers('Accept' => 'application/json', 'Accept-Language' => 'en_US')
          .post("#{base_url}/v1/oauth2/token", {
                  form: {
                    grant_type: 'client_credentials'
                  }
                })

    raise PaypalApi::Error, "Access token error: [#{res.status}] #{res.body}" if res.status != 200

    body = JSON.parse(res.body)
    raise PaypalApi::Error, "Unsupported token: #{body}" if body['token_type'] != 'Bearer'

    token = body['access_token']
    expires_at = Time.zone.now + body['expires_in'].seconds
    { token: token, expires_at: expires_at }
  end
end
