Cuando('reseteo el estado') do
  @response = Faraday.post(RESET_URL)
end

Entonces('el producto queda registrado') do
  expect(@response.status).to eq 201
  expect(JSON.parse(@response.body)['id']).to be_positive
end
