void main() {
  // Map of pizza prices
  const pizzaPrices = {
    'margherita': 5.5,
    'pepperoni': 7.5,
    'vegetarian': 6.5,
  };

  // Example order
  const order = ['margherita', 'pepperoni', 'pineapple'];

  // Your code
  double total = 0.0;
  final List<String> unavailable = [];

  for (var pizza in order) {
      if (pizzaPrices.containsKey(pizza)) {
        total += pizzaPrices[pizza]!;
      } else {
        unavailable.add(pizza);
      }
    }

    if (unavailable.isNotEmpty) {
      print('Alert: ${unavailable.join()} is not on the menu.');
    }

    print('Total: \$${total}');
 
}
