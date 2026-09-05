Cuando('intento comprar {int} unidad(es) del producto {string}') do |cantidad, producto|
  @request = { "producto": producto, "cantidad": cantidad, "carrito": CARRITO }
  @response = Faraday.post(CART_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Entonces('el carrito tiene {int} items') do |cantidad|
  expect(JSON.parse(@response.body)['cantidad_de_items']).to eq cantidad
end
