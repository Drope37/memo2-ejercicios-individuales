require 'sinatra'
require 'json'
require_relative './model/fabrica_de_vehiculos'

DECIMALES_DE_LA_RESPUESTA = 1

set :bind, '0.0.0.0'

get '/' do
  'cotizador'
end

get '/cotizar' do
  vehiculo = FabricaDeVehiculos.crear(
    params['tipo'],
    Integer(params['cilindrada']),
    Integer(params['kilometros'])
  )

  content_type :json
  {
    ci: vehiculo.coeficiente_impositivo.round(DECIMALES_DE_LA_RESPUESTA),
    vm: vehiculo.valor_de_mercado.round(DECIMALES_DE_LA_RESPUESTA)
  }.to_json
rescue ErrorDeNegocio => e
  status 400
  content_type :json
  { error: e.message }.to_json
end
