# rubocop:disable all
ENV['APP_MODE'] = 'test'
require 'rack/test'
require 'rspec/expectations'
require_relative '../../app.rb'
require 'faraday'

DB = Configuration.db
Sequel.extension :migration
logger = Configuration.logger
db = Configuration.db
db.loggers << logger
Sequel::Migrator.run(db, 'db/migrations')


include Rack::Test::Methods
def app
  Sinatra::Application
end


After do |_scenario|
  Faraday.post('/reset')
end

BASE_URL = ENV.fetch('BASE_URL', '')

PRODUCT_URL = BASE_URL + '/productos'
PROMO_URL   = BASE_URL + '/promos'
CART_URL    = BASE_URL + '/carritos'
PAY_URL     = BASE_URL + '/pagos'
DATE_URL    = BASE_URL + '/date'
RESET_URL   = BASE_URL + '/reset'

DESCUENTO_2_POR_1       = '2x1'
DESCUENTO_TARJETA       = 'tarjeta'
DESCUENTO_EFECTIVO      = 'efectivo'
DESCUENTO_FIN_DE_SEMANA = 'finde'
DESCUENTO_CATEGORIA     = 'categoria'
DESCUENTO_A_POR_B       = 'aporb'
