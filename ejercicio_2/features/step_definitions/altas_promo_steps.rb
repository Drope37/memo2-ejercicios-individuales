Entonces('la promo queda registrada') do
  expect(@response.status).to eq 201
  expect(JSON.parse(@response.body)['id']).to be_positive
end
