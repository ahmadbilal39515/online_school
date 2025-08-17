PDFKit.configure do |config|
  if ENV['RAILS_ENV'] == 'production' || ENV['RAILS_ENV'] == 'staging'
    config.wkhtmltopdf = '/app/bin/wkhtmltopdf'
  else
    config.wkhtmltopdf = Gem.bin_path('wkhtmltopdf-binary', 'wkhtmltopdf') rescue `which wkhtmltopdf`.chomp
  end
  
  config.default_options = {
    page_size: 'Letter',
    margin_top: '0.75in',
    margin_right: '0.75in',
    margin_bottom: '0.75in',
    margin_left: '0.75in',
    encoding: 'UTF-8',
    zoom: 1.3
  }
end