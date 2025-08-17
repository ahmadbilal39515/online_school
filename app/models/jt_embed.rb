class JtEmbed
  require 'oembed'
  attr_accessor :link

  PROVIDER_SUBSTRINGS = %w( loom youtube youtu.be vimeo ted.com spotify )

  def initialize link
    @link = link
  end

  def call
    return false unless potential_embed?
    oembed_response
  end

  private

    def potential_embed?
      PROVIDER_SUBSTRINGS.any? { |substring| link.include?(substring) }
    end

    def oembed_response
      custom_providers
      OEmbed::Providers.register_all
      OEmbed::Providers.register_fallback(OEmbed::Providers::Noembed, OEmbed::ProviderDiscovery)
      OEmbed::Providers.get(link).fields
    rescue OEmbed::NotFound
      return false
    end

    def custom_providers
      loom = OEmbed::Provider.new("https://www.loom.com/v1/oembed", :json)
      loom << "https://www.loom.com/share/*"
      OEmbed::Providers.register(loom)
    end
end
