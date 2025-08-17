class PdfGenerator
  def initialize(content:, options: {})
    @content = content
    @options = options
  end

  def generate
    kit = PDFKit.new(@content, @options)
    pdf = kit.to_pdf
    pdf
  end

  def self.generate_pdf(content, options = {})
    new(content: content, options: options).generate
  end
end
