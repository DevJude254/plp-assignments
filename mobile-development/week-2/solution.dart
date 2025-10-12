void main() {
  // Initial shopping cart with items and prices
  List<double> shoppingCart = [25.0, 8.5, 15.0, 45.0, 5.0, 12.0, 9.0, 30.0];
  
  print('Initial Shopping Cart: \$${shoppingCart.map((price) => price.toStringAsFixed(2)).join(', ')}');
  
  // Filter Items - Remove items below $10 using anonymous function
  List<double> filteredItems = shoppingCart.where((price) => price >= 10.0).toList();
  print('\n1. After filtering items below \$10: \$${filteredItems.map((price) => price.toStringAsFixed(2)).join(', ')}');
  
  // Apply Discount - Higher-order function to reduce prices by percentage
  List<double> discountedItems = applyDiscount(filteredItems, 15.0); // 15% discount
  print('2. After 15% discount: \$${discountedItems.map((price) => price.toStringAsFixed(2)).join(', ')}');
  
  // Calculate Total - Compute final price with optional tax
  double totalWithTax = calculateTotal(discountedItems, taxRate: 8.0); // 8% tax
  double totalWithoutTax = calculateTotal(discountedItems);
  print('3. Total without tax: \$${totalWithoutTax.toStringAsFixed(2)}');
  print('   Total with 8% tax: \$${totalWithTax.toStringAsFixed(2)}');
  
  // Factorial Discount - Extra discount based on factorial of item count
  double finalPrice = applyFactorialDiscount(totalWithTax, discountedItems.length);
  print('4. After factorial discount: \$${finalPrice.toStringAsFixed(2)}');
  
  // SteDisplay Final Price
  print('\n=== FINAL PRICE ===');
  print('Total amount due: \$${finalPrice.toStringAsFixed(2)}');
  
  // Additional demonstration
  demonstrateAdvancedFeatures(shoppingCart);
}

// Higher-order function to apply discount percentage
List<double> applyDiscount(List<double> items, double discountPercentage) {
  // Using map with an anonymous function to apply discount
  return items.map((price) {
    return price * (1 - discountPercentage / 100);
  }).toList();
}

// Function to calculate total with optional tax parameter
double calculateTotal(List<double> items, {double taxRate = 0.0}) {
  // Using reduce with an anonymous function to sum prices
  double subtotal = items.reduce((value, element) => value + element);
  return subtotal * (1 + taxRate / 100);
}

// Recursive function to calculate factorial
int factorial(int n) {
  // Base case
  if (n <= 1) return 1;
  // Recursive case
  return n * factorial(n - 1);
}

// Function to apply factorial-based discount
double applyFactorialDiscount(double total, int itemCount) {
  // Anonymous function to calculate discount percentage based on factorial
  double calculateDiscountPercentage(int count) {
    int fact = factorial(count);
    // Cap the discount at 20% to avoid excessive discounts
    return (fact % 20).toDouble();
  }
  
  double discountPercent = calculateDiscountPercentage(itemCount);
  double discountAmount = total * (discountPercent / 100);
  
  print('   Factorial discount: $discountPercent% (based on $itemCount items, factorial: ${factorial(itemCount)})');
  print('   Discount amount: \$${discountAmount.toStringAsFixed(2)}');
  
  return total - discountAmount;
}

// Additional function to demonstrate more functional programming concepts
void demonstrateAdvancedFeatures(List<double> cart) {
  print('\n=== ADVANCED FUNCTIONAL PROGRAMMING DEMONSTRATION ===');
  
  // Using multiple higher-order functions in sequence
  double complexCalculation = cart
      .where((price) => price > 10.0)                    // Filter
      .map((price) => price * 0.9)                       // 10% discount
      .where((price) => price < 40.0)                    // Filter again
      .fold(0.0, (sum, price) => sum + price);           // Sum with initial value
  
  print('Complex calculation result: \$${complexCalculation.toStringAsFixed(2)}');
  
  // Function that returns a function (closure)
  Function createMultiplier(double factor) {
    return (double value) => value * factor;
  }
  
  var doubleIt = createMultiplier(2.0);
  var halfIt = createMultiplier(0.5);
  
  print('Double 15.0: ${doubleIt(15.0)}');
  print('Half of 30.0: ${halfIt(30.0)}');
  
  // Using anonymous functions with collections
  List<String> priceDescriptions = cart.map((price) {
    if (price < 10) return 'Budget: \$$price';
    if (price < 25) return 'Standard: \$$price';
    return 'Premium: \$$price';
  }).toList();
  
  print('Price descriptions: $priceDescriptions');
  
  // Recursive function to process cart in chunks
  double processChunk(List<double> items, int chunkSize) {
    if (items.isEmpty) return 0.0;
    
    double chunkTotal = items.take(chunkSize).reduce((a, b) => a + b);
    
    if (items.length <= chunkSize) {
      return chunkTotal;
    } else {
      return chunkTotal + processChunk(items.sublist(chunkSize), chunkSize);
    }
  }
  
  double chunkedTotal = processChunk(cart, 3);
  print('Chunked processing total (chunk size 3): \$${chunkedTotal.toStringAsFixed(2)}');
}