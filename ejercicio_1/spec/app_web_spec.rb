ENV['APP_ENV'] = 'test'
require 'spec_helper'
require_relative '../app_web'
require 'rack/test'
require 'json'

describe 'App web' do
  include Rack::Test::Methods

  def app
    Sinatra::Application
  end

  it 'responde en la raiz' do
    get '/'
    expect(last_response).to be_ok
  end

  it 'cotizar un auto de 1000 cilindradas y 1000 kilometros devuelve su ci y su vm en json' do
    get '/cotizar?tipo=auto&cilindrada=1000&kilometros=1000'

    expect(last_response).to be_ok
    expect(last_response.content_type).to include('application/json')
    expect(JSON.parse(last_response.body)).to eq({ 'ci' => 1.0, 'vm' => 500.0 })
  end

  it 'cotizar una camioneta de 1000 cilindradas y 2000 kilometros devuelve su ci y su vm' do
    get '/cotizar?tipo=camioneta&cilindrada=1000&kilometros=2000'

    expect(last_response).to be_ok
    expect(JSON.parse(last_response.body)).to eq({ 'ci' => 1.5, 'vm' => 7.5 })
  end

  it 'cotizar un camion de 1000 cilindradas y 3000 kilometros devuelve su ci y su vm' do
    get '/cotizar?tipo=camion&cilindrada=1000&kilometros=3000'

    expect(last_response).to be_ok
    expect(JSON.parse(last_response.body)).to eq({ 'ci' => 2.0, 'vm' => 5.0 })
  end

  it 'cotizar redondea el valor de mercado a un decimal' do
    get '/cotizar?tipo=auto&cilindrada=1000&kilometros=300'

    expect(JSON.parse(last_response.body)).to eq({ 'ci' => 1.0, 'vm' => 769.2 })
  end

  it 'cotizar sin parametros devuelve 400' do
    get '/cotizar'

    expect(last_response.status).to eq 400
  end

  it 'cotizar con un tipo de vehiculo desconocido devuelve 400' do
    get '/cotizar?tipo=avion&cilindrada=1000&kilometros=1000'

    expect(last_response.status).to eq 400
    expect(last_responde.content_type).to include('application/json')
    expect(JSON.parse(last_response.body)['error']).to include('avion')
  end

  it 'cotizar con una cilindrada invalida devuelve 400 con un json que detalle del error' do
    get '/cotizar?tipo=auto&cilindrada=3000&kilometros=1000'

    expect(last_response.status).to eq 400
    expect(JSON.parse(last_response.body)['error']).to include('3000')
  end

  it 'cotizar sin kilometros negativos devuelve 400' do
    get '/cotizar?tipo=auto&cilindrada=1000&kilometros=-1'

    expect(last_response.status).to eq 400
    expect(JSON.parse(last_response.body)['error']).to include('-1')
  end
end
