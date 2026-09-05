Cuando('la promo {string} para el producto {string}') do |tipo, producto|
  @request = { "nombre": tipo, "producto": producto }
  @response = Faraday.post(PROMO_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Entonces('la promo queda registrada') do
  expect(@response.status).to eq 201
  expect(JSON.parse(@response.body)['id']).to be_positive
end
