import 'package:collection/collection.dart';
import 'package:delivery_app/models/cart_item.dart';
import 'package:delivery_app/models/food.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Restaurant extends ChangeNotifier{


 final List<Food> _menu = [


  

  Food(
    name: "Aloha Burger",
    description: 
        "A tropical delight with juicy beef patty, grilled pineapple, teriyaki sauce, and Swiss cheese.", 
    price: 12.99, 
    imagePath: "lib/images/burgers/aloha_burger.jpg", 
    category: FoodCategory.burgers, 
    availableAddons: [
      Addon(name: "Extra cheese", price: 0.99),
      Addon(name: "Bacon", price: 1.99),
      Addon(name: "Avocado", price: 2.99),
    ],
  ),
  
  Food(
    name: "BBA Burger",
    description: 
        "The ultimate burger with beef patty, crispy bacon, fresh avocado, and special sauce.", 
    price: 14.99, 
    imagePath: "lib/images/burgers/bbq_burger.jpg", 
    category: FoodCategory.burgers, 
    availableAddons: [
      Addon(name: "Extra cheese", price: 0.99),
      Addon(name: "Double bacon", price: 2.99),
      Addon(name: "Fried egg", price: 1.99),
    ],
  ),
  
  Food(
    name: "Blue Moon Burger",
    description: 
        "A unique burger with blue cheese, caramelized onions, and special moon sauce.", 
    price: 13.99, 
    imagePath: "lib/images/burgers/bluemoon_burger.jpg", 
    category: FoodCategory.burgers, 
    availableAddons: [
      Addon(name: "Extra blue cheese", price: 1.99),
      Addon(name: "Bacon", price: 1.99),
      Addon(name: "Mushrooms", price: 1.99),
    ],
  ),
  
  Food(
    name: "Classic Cheeseburger",
    description: 
        "A juicy beef patty with melted cheddar, lettuce, tomato, and a hint of onion and pickle.", 
    price: 10.99, 
    imagePath: "lib/images/burgers/cheese_burger.jpg", 
    category: FoodCategory.burgers, 
    availableAddons: [
      Addon(name: "Extra cheese", price: 0.99),
      Addon(name: "Bacon", price: 1.99),
      Addon(name: "Avocado", price: 2.99),
    ],
  ),
  
  Food(
    name: "Vegetarian Burger",
    description: 
        "A delicious plant-based patty with fresh vegetables and special herb sauce.", 
    price: 11.99, 
    imagePath: "lib/images/burgers/vege_burger.jpg", 
    category: FoodCategory.burgers, 
    availableAddons: [
      Addon(name: "Extra avocado", price: 1.99),
      Addon(name: "Grilled mushrooms", price: 1.99),
      Addon(name: "Vegan cheese", price: 1.99),
    ],
  ),


  Food(
    name: "Asian Sesame Salad",
    description: 
        "Fresh mixed greens with sesame dressing, crispy wontons, and toasted almonds.", 
    price: 9.99, 
    imagePath: "lib/images/salads/asiansesame_salad.jpg", 
    category: FoodCategory.salads, 
    availableAddons: [
      Addon(name: "Grilled chicken", price: 3.99),
      Addon(name: "Shrimp", price: 4.99),
      Addon(name: "Extra dressing", price: 0.99),
    ],
  ),

  Food(
    name: "Caesar Salad",
    description: 
        "Crisp romaine lettuce with Caesar dressing, parmesan cheese, and garlic croutons.", 
    price: 8.99, 
    imagePath: "lib/images/salads/caesar_salad.jpg", 
    category: FoodCategory.salads, 
    availableAddons: [
      Addon(name: "Grilled chicken", price: 3.99),
      Addon(name: "Anchovies", price: 1.99),
      Addon(name: "Extra parmesan", price: 1.99),
    ],
  ),

  Food(
    name: "Greek Salad",
    description: 
        "Fresh tomatoes, cucumbers, red onions, feta cheese, and Kalamata olives with olive oil dressing.", 
    price: 10.99, 
    imagePath: "lib/images/salads/Greek_salad.jpg", 
    category: FoodCategory.salads, 
    availableAddons: [
      Addon(name: "Grilled chicken", price: 3.99),
      Addon(name: "Extra feta", price: 1.99),
      Addon(name: "Extra olives", price: 1.99),
    ],
  ),

  Food(
    name: "Quinoa Salad",
    description: 
        "Nutritious quinoa with roasted vegetables, feta cheese, and lemon herb dressing.", 
    price: 11.99, 
    imagePath: "lib/images/salads/quinoa_salad.jpg", 
    category: FoodCategory.salads, 
    availableAddons: [
      Addon(name: "Avocado", price: 2.99),
      Addon(name: "Grilled salmon", price: 5.99),
      Addon(name: "Extra vegetables", price: 1.99),
    ],
  ),

  Food(
    name: "Southwest Salad",
    description: 
        "Mixed greens with corn, black beans, avocado, tortilla strips, and chipotle ranch dressing.", 
    price: 10.99, 
    imagePath: "lib/images/salads/southwest_salad.jpg", 
    category: FoodCategory.salads, 
    availableAddons: [
      Addon(name: "Grilled chicken", price: 3.99),
      Addon(name: "Extra avocado", price: 2.99),
      Addon(name: "Sour cream", price: 0.99),
    ],
  ),

  //sides
  Food(
    name: "Garlic Bread",
    description: 
        "Warm crusty bread topped with garlic butter and herbs, perfectly baked.", 
    price: 4.99, 
    imagePath: "lib/images/sides/garlic_bread_side.jpg", 
    category: FoodCategory.sides, 
    availableAddons: [
      Addon(name: "Extra garlic butter", price: 0.99),
      Addon(name: "Mozzarella cheese", price: 1.99),
      Addon(name: "Marinara sauce", price: 0.99),
    ],
  ),

  Food(
    name: "Loaded Fries",
    description: 
        "Crispy golden fries topped with cheese, bacon bits, and green onions.", 
    price: 6.99, 
    imagePath: "lib/images/sides/loaded_fries_side.jpg", 
    category: FoodCategory.sides, 
    availableAddons: [
      Addon(name: "Extra cheese", price: 1.99),
      Addon(name: "Sour cream", price: 0.99),
      Addon(name: "Jalapeños", price: 0.99),
    ],
  ),

  Food(
    name: "Mac & Cheese",
    description: 
        "Creamy macaroni with three cheese blend and crispy breadcrumb topping.", 
    price: 5.99, 
    imagePath: "lib/images/sides/mac_side.jpg", 
    category: FoodCategory.sides, 
    availableAddons: [
      Addon(name: "Bacon bits", price: 1.99),
      Addon(name: "Extra cheese", price: 1.99),
      Addon(name: "Truffle oil", price: 2.99),
    ],
  ),

  Food(
    name: "Onion Rings",
    description: 
        "Crispy beer-battered onion rings served with dipping sauce.", 
    price: 5.99, 
    imagePath: "lib/images/sides/onion_rings_side.jpg", 
    category: FoodCategory.sides, 
    availableAddons: [
      Addon(name: "Extra dipping sauce", price: 0.99),
      Addon(name: "Spicy seasoning", price: 0.99),
      Addon(name: "Cheese dip", price: 1.99),
    ],
  ),

  Food(
    name: "Sweet Potato Fries",
    description: 
        "Crispy sweet potato fries with a hint of cinnamon and sea salt.", 
    price: 5.99, 
    imagePath: "lib/images/sides/sweet_potato_side.jpg", 
    category: FoodCategory.sides, 
    availableAddons: [
      Addon(name: "Maple dip", price: 0.99),
      Addon(name: "Marshmallow fluff", price: 1.99),
      Addon(name: "Cinnamon sugar", price: 0.99),
    ],
  ),

  //desserts
  Food(
    name: "Ice Cream Cake",
    description: 
        "Layers of vanilla and chocolate ice cream with cookie crunch and fudge topping.", 
    price: 7.99, 
    imagePath: "lib/images/desserts/ice_cream_cake.jpg", 
    category: FoodCategory.desserts, 
    availableAddons: [
      Addon(name: "Extra fudge", price: 0.99),
      Addon(name: "Whipped cream", price: 0.99),
      Addon(name: "Cherry on top", price: 0.99),
    ],
  ),

  Food(
    name: "French Macaroons",
    description: 
        "Delicate almond meringue cookies with assorted fruit fillings.", 
    price: 8.99, 
    imagePath: "lib/images/desserts/macaroons.jpg", 
    category: FoodCategory.desserts, 
    availableAddons: [
      Addon(name: "Extra macaroons", price: 1.99),
      Addon(name: "Chocolate drizzle", price: 0.99),
      Addon(name: "Ice cream scoop", price: 2.99),
    ],
  ),

  Food(
    name: "Opera Cake",
    description: 
        "Elegant French cake with layers of almond sponge, coffee buttercream, and chocolate ganache.", 
    price: 6.99, 
    imagePath: "lib/images/desserts/opera_cake.jpg", 
    category: FoodCategory.desserts, 
    availableAddons: [
      Addon(name: "Extra ganache", price: 0.99),
      Addon(name: "Coffee syrup", price: 0.99),
      Addon(name: "Vanilla ice cream", price: 2.99),
    ],
  ),

  Food(
    name: "Raspberry Mousse",
    description: 
        "Light and airy raspberry mousse with fresh berry compote.", 
    price: 5.99, 
    imagePath: "lib/images/desserts/raspberry_mousse.jpg", 
    category: FoodCategory.desserts, 
    availableAddons: [
      Addon(name: "Extra berries", price: 1.99),
      Addon(name: "Whipped cream", price: 0.99),
      Addon(name: "Chocolate shavings", price: 0.99),
    ],
  ),

  Food(
    name: "Strawberry Cake",
    description: 
        "Moist vanilla cake layered with fresh strawberries and cream.", 
    price: 6.99, 
    imagePath: "lib/images/desserts/strawberry_cake.jpg", 
    category: FoodCategory.desserts, 
    availableAddons: [
      Addon(name: "Extra strawberries", price: 1.99),
      Addon(name: "Strawberry sauce", price: 0.99),
      Addon(name: "Ice cream", price: 2.99),
    ],
  ),

  //drinks
  Food(
    name: "Frappuccino",
    description: 
        "Iced blended coffee drink with whipped cream and caramel drizzle.", 
    price: 5.99, 
    imagePath: "lib/images/drinks/frappuccino.jpg", 
    category: FoodCategory.drinks, 
    availableAddons: [
      Addon(name: "Extra shot", price: 1.99),
      Addon(name: "Whipped cream", price: 0.99),
      Addon(name: "Caramel syrup", price: 0.99),
    ],
  ),

  Food(
    name: "Matcha Latte",
    description: 
        "Traditional Japanese green tea powder whisked with steamed milk.", 
    price: 4.99, 
    imagePath: "lib/images/drinks/matcha.jpg", 
    category: FoodCategory.drinks, 
    availableAddons: [
      Addon(name: "Extra matcha", price: 1.99),
      Addon(name: "Vanilla syrup", price: 0.99),
      Addon(name: "Oat milk", price: 0.99),
    ],
  ),

  Food(
    name: "Oreo Milkshake",
    description: 
        "Creamy vanilla milkshake blended with Oreo cookies and topped with whipped cream.", 
    price: 6.99, 
    imagePath: "lib/images/drinks/oreo_milkshake.jpg", 
    category: FoodCategory.drinks, 
    availableAddons: [
      Addon(name: "Extra Oreos", price: 1.99),
      Addon(name: "Chocolate syrup", price: 0.99),
      Addon(name: "Ice cream scoop", price: 1.99),
    ],
  ),

  Food(
    name: "Pink Lemonade Cocktail",
    description: 
        "Refreshing pink lemonade with a hint of vodka and fresh mint.", 
    price: 8.99, 
    imagePath: "lib/images/drinks/pink_lemonade_cocktail.jpg", 
    category: FoodCategory.drinks, 
    availableAddons: [
      Addon(name: "Extra mint", price: 0.99),
      Addon(name: "Lemon slice", price: 0.99),
      Addon(name: "Simple syrup", price: 0.99),
    ],
  ),

  Food(
    name: "Vanilla Strawberry Smoothie",
    description: 
        "Creamy smoothie with vanilla yogurt, fresh strawberries, and honey.", 
    price: 5.99, 
    imagePath: "lib/images/drinks/vanilla_strawberry.jpg", 
    category: FoodCategory.drinks, 
    availableAddons: [
      Addon(name: "Protein powder", price: 1.99),
      Addon(name: "Extra strawberries", price: 1.99),
      Addon(name: "Honey drizzle", price: 0.99),
    ],
  ),
 ];


final List<CartItem> _cart = [];


String _deliveryAddress = '99 Hollywood Bly';



List<Food> get menu => _menu;
List<CartItem> get cart => _cart;
String get deliveryAddress => _deliveryAddress;





void addToCart(Food food, List<Addon> selectedAddons) {
  
  CartItem? cartItem = _cart.firstWhereOrNull((item) {
    final bool sameFood = item.food == food;

    final bool sameAddons = const ListEquality().equals(
      item.selectedAddons,
      selectedAddons,
    );

    return sameFood && sameAddons;
  });


  if (cartItem != null) {
    cartItem.quantity++;
  } else {
  
    _cart.add(
      CartItem(food: food, selectedAddons: selectedAddons),
    );
  }

  notifyListeners();
}



void removeFromCart(CartItem cartItem) {
  int cartIndex = _cart.indexOf(cartItem);

  if (cartIndex != -1) {
    if (_cart[cartIndex].quantity > 1) {
      _cart[cartIndex].quantity--;
    } else {
      _cart.removeAt(cartIndex);
    }
  }

  notifyListeners();
}


double getTotalPrice(){
  double total = 0.0;

  for (CartItem cartItem in _cart) {
    double itemTotal = cartItem.food.price;

    for(Addon addon in cartItem.selectedAddons){
      itemTotal += addon.price;
    }

    total += itemTotal * cartItem.quantity;
  }

  return total;
}



int getTotalItemCount(){
  int totalItemCount = 0;

  for (CartItem cartItem in _cart) {
    totalItemCount += cartItem.quantity;
  }
  return totalItemCount;
}


void clearCart() {
  _cart.clear();
  notifyListeners();
}


void updateDeliveryAddress(String newAddress) {
  _deliveryAddress = newAddress;
  notifyListeners();
}


String displayCartReceipt() {
  final receipt = StringBuffer();
  receipt.writeln("Here's your receipt.");
  receipt.writeln();


  String formattedDate = 
     DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
  receipt.writeln(formattedDate);
  receipt.writeln();
  receipt.writeln("----------");

  for(final CartItem in _cart) {
    receipt.writeln("${CartItem.quantity} * ${CartItem.food.name} - ${_formatPrice(CartItem.food.price)}");
    if (CartItem.selectedAddons.isNotEmpty) {
      receipt
        .writeln("   Add-ons:  ${_formatAddons(CartItem.selectedAddons)}");
    }
    receipt.writeln();
  }

  receipt.writeln("-----------");
  receipt.writeln();
  receipt.writeln("Total Items: ${getTotalItemCount()}");
  receipt.writeln("Total Price: ${_formatPrice(getTotalPrice())}");
  receipt.writeln();
  receipt.writeln("Delivering to: $deliveryAddress");
  


  return receipt.toString();

}


String _formatPrice(double price) {
  return "\$${price.toStringAsFixed(2)}";
}


String _formatAddons(List<Addon> addons) {
  return addons.map((addon) =>"${addon.name} (${_formatPrice(addon.price)})")
  .join(", ");
}


}
