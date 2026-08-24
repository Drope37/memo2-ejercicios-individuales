require 'sinatra'
require 'json'
require_relative './model/fabrica_de_vehiculos'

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
  { ci: vehiculo.coeficiente_impositivo, vm: vehiculo.valor_de_mercado }.to_json
end
