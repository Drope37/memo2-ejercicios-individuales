Cuando('reseteo el estado') do
  @response = Faraday.post(RESET_URL)
end

Entonces('el producto {string} queda registrado') do |nombre|
  expect(@response.status).to eq 201
  expect(JSON.parse(@response.body)['nombre']).to eq nombre
end
