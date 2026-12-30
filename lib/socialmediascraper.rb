require "json"
require "net/http"
require "securerandom"
require "uri"

module SocialMediaScraper
  VERSION = "1.0.0"
  DEFAULT_BASE_URL = "https://socialmediascraper.org"

  class Error < StandardError
    attr_reader :status, :body

    def initialize(message, status: 0, body: nil)
      super(message)
      @status = status
      @body = body
    end
  end

  class Client
    attr_reader :api_key, :base_url

    def initialize(api_key: ENV["SOCIALMEDIASCRAPER_API_KEY"], base_url: DEFAULT_BASE_URL, timeout: 30)
      @api_key = api_key.to_s
      @base_url = base_url.to_s.sub(%r{/+$}, "")
      @timeout = timeout
    end

    def get(path, params: {}, idempotency_key: SecureRandom.uuid, auth: true)
      clean = path.start_with?("/") ? path : "/#{path}"
      uri = URI.parse("#{@base_url}#{clean}")
      filtered = params.reject { |_, v| v.nil? || v.to_s.empty? }
      uri.query = URI.encode_www_form(filtered) unless filtered.empty?

      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = uri.scheme == "https"
      http.read_timeout = @timeout
      req = Net::HTTP::Get.new(uri.request_uri)
      req["Accept"] = "application/json"
      req["User-Agent"] = "socialmediascraper-ruby/#{VERSION}"
      req["Idempotency-Key"] = idempotency_key
      if auth
        raise Error.new("Missing SOCIALMEDIASCRAPER_API_KEY", status: 401) if @api_key.empty?
        req["x-api-key"] = @api_key
      end
      res = http.request(req)
      parsed = res.body && !res.body.empty? ? (JSON.parse(res.body) rescue res.body) : {}
      raise Error.new("HTTP #{res.code}", status: res.code.to_i, body: parsed) unless res.is_a?(Net::HTTPSuccess)
      parsed
    end

    def tiktok_profile(handle:, cache_max_age: nil)
      get("/v1/tiktok/profile", params: { handle: handle, cache_max_age: cache_max_age })
    end

    def instagram_profile(handle:)
      get("/v1/instagram/profile", params: { handle: handle })
    end

    def youtube_transcript(url:)
      get("/v1/youtube/transcript", params: { url: url })
    end
  end
end
