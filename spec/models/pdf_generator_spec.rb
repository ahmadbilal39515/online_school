# frozen_string_literal: true

require 'rails_helper'
require 'pdfkit'

RSpec.describe PdfGenerator, type: :model do
  let(:content) { '<h1>Hello, World!</h1>' }
  let(:options) { { page_size: 'Letter' } }

  describe '#generate' do
    it 'should generate PDF from HTML content' do
      pdf_generator = PdfGenerator.new(content: content, options: options)
      pdf_content = pdf_generator.generate

      expect(pdf_content).not_to be_nil
      expect(pdf_content.length).to be > 0
      expect(pdf_content).to start_with('%PDF')
    end

    it 'should handle empty content' do
      pdf_generator = PdfGenerator.new(content: '', options: options)
      pdf_content = pdf_generator.generate

      expect(pdf_content).not_to be_nil
      expect(pdf_content).to start_with('%PDF')
    end

    it 'should accept different page sizes' do
      pdf_generator = PdfGenerator.new(content: content, options: { page_size: 'A4' })
      pdf_content = pdf_generator.generate

      expect(pdf_content).not_to be_nil
      expect(pdf_content).to start_with('%PDF')
    end
  end
end
