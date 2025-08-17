class TextRenderer
  include ActionView::Helpers::SanitizeHelper

  def initialize(text)
    @text = text
  end

  def render
    return "" if @text.blank?

    linked = auto_link(@text)
    html   = change_link_target(linked)

    sanitize(html,
      tags: %w(a b i strong em p ul ol li span div br iframe video source img),
      attributes: %w(href src target rel class width height frameborder allowfullscreen style)
    )
  end

  private

    def change_link_target(text)
      doc = Nokogiri::HTML.fragment(text)
      doc.css('a').each do |link|
        link['target'] = '_blank'
        link['rel'] = 'noopener'
      end
      doc.to_html
    end

    def auto_link(text)
      Rinku.auto_link(text, :all, 'target="_blank"', ['a', 'pre', 'code', 'kbd', 'script', 'figure'])
    end
end
