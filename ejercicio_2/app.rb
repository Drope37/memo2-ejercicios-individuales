require 'sinatra'
require 'sinatra/json'
require 'sequel'
require 'sinatra/custom_logger'
require_relative './config/configuration'
require_relative './lib/version'
Dir[File.join(__dir__, 'dominio', '*.rb')].each { |file| require file }
Dir[File.join(__dir__, 'persistencia', '*.rb')].each { |file| require file }

CARPETA_VISTAS = 'vistas'.freeze
FILEPATH_RELATIVO_OPENAPI = './openapi.json'.freeze

configure do
  customer_logger = Configuration.logger
  DB = Configuration.db # rubocop:disable  Lint/ConstantDefinitionInBlock
  DB.loggers << customer_logger
  set :logger, customer_logger
  set :default_content_type, :json
  set :environment, ENV['APP_MODE'].to_sym
  set :views, File.join(__dir__, CARPETA_VISTAS)
  set :show_exceptions, :after_handler
  repo_productos = RepositorioProductos.new
  set :sistema,
      Sistema.new(carritos: RepositorioCarritos.new(repo_productos), productos: repo_productos,
                  promociones: RepositorioPromociones.new(repo_productos))
  customer_logger.info('Iniciando sistema...')
end

def habilitar_cors(response)
  response.headers['Access-Control-Allow-Origin'] = '*'
  response.headers['Access-Control-Allow-Methods'] = 'GET, POST, PUT, DELETE, OPTIONS'
  response.headers['Access-Control-Allow-Headers'] = 'Origin, Content-Type, Accept, Authorization'
end

before do
  habilitar_cors(response)

  if !request.body.nil? && request.body.size.positive?
    request.body.rewind
    @params = JSON.parse(request.body.read, symbolize_names: true)
  end
end

error ErrorDeNegocio do
  status 400
  { error: env['sinatra.error'].message }.to_json
end

def sistema
  settings.sistema
end

options '*' do
  habilitar_cors(response)
  200
end

def servir_swagger
  erb :swagger
end

get '/version' do
  json({ version: Version.current })
end

post '/reset' do
  sistema.reset
  status 200
end

post '/productos' do
  logger.debug("POST /productos: #{@params}")
  producto = sistema.crear_producto(@params[:nombre], @params[:precio])
  status 201
  { id: producto.id }.to_json
end

post '/promos' do
  logger.debug("POST /promos: #{@params}")
  promocion = sistema.crear_promocion(@params[:nombre], @params[:producto], @params[:descuento])
  status 201
  { id: promocion.id }.to_json
end

post '/carritos' do
  logger.debug("POST /carritos: #{@params}")
  carrito = sistema.agregar_al_carrito(@params[:carrito], @params[:producto], @params[:cantidad])
  status 200
  { cantidad_de_items: carrito.cantidad_de_items }.to_json
end

post '/pagos' do
  logger.debug("POST /pagos: #{@params}")
  monto = sistema.pagar(@params[:carrito], @params[:metodo_de_pago])
  status 201
  { monto_a_pagar: monto.to_f }.to_json
end

post '/date' do
  logger.debug("POST /date: #{@params}")
  sistema.establecer_fecha(@params[:fecha])
  status 200
end

get '/openapi.json' do
  status 200
  send_file File.join(__dir__, FILEPATH_RELATIVO_OPENAPI)
end

get '/swagger' do
  content_type 'text/html'
  status 200
  servir_swagger
end
