Cuando('reseteo el estado') do
  @response = Faraday.post(RESET_URL)
end

Cuando('doy de alta un producto sin nombre') do
  @request = { precio: 10 }
  @response = Faraday.post(PRODUCT_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Cuando('doy de alta un producto sin precio') do
  @request = { nombre: 'Gaseosa' }
  @response = Faraday.post(PRODUCT_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Entonces('el producto queda registrado') do
  expect(@response.status).to eq 201
  expect(JSON.parse(@response.body)['id']).to be_positive
end
