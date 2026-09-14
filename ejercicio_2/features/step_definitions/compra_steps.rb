Cuando('intento comprar {int} unidad(es) del producto {string}') do |cantidad, producto|
  @request = { "producto": producto, "cantidad": cantidad, "carrito": CARRITO }
  @response = Faraday.post(CART_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Cuando('intento pagar el carrito {int} con {string}') do |carrito, metodo_de_pago|
  @request = { "metodo_de_pago": metodo_de_pago, "carrito": carrito }
  @response = Faraday.post(PAY_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Cuando('intento pagar el carrito {string} con {string}') do |carrito, metodo_de_pago|
  @request = { "metodo_de_pago": metodo_de_pago, "carrito": carrito }
  @response = Faraday.post(PAY_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Cuando('intento comprar {int} unidad(es) del producto {string} en el carrito {string}') do
  |cantidad, producto, carrito|
  @request = { "producto": producto, "cantidad": cantidad, "carrito": carrito }
  @response = Faraday.post(CART_URL, @request.to_json, 'Content-Type' => 'application/json')
end

Entonces('el carrito tiene {int} items') do |cantidad|
  expect(JSON.parse(@response.body)['cantidad_de_items']).to eq cantidad
end
