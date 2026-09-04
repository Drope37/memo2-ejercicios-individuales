Entonces('el carrito tiene {int} items') do |cantidad|
  expect(JSON.parse(@response.body)['cantidad_de_items']).to eq cantidad
end
