# Shopping Cart Calculator

A Dart program that demonstrates functional programming concepts through a shopping cart price calculation system.

## Features

- **Item Filtering**: Removes items below a minimum price threshold
- **Discount Application**: Applies percentage-based discounts to items
- **Tax Calculation**: Computes totals with optional tax rates
- **Factorial Discount**: Applies special discounts based on the number of items using factorial calculations
- **Advanced Functional Programming**: Demonstrates higher-order functions, closures, and recursion

## How It Works

The program processes a shopping cart through several steps:

1. Filters out items priced below $10
2. Applies a 15% discount to remaining items
3. Calculates the total with and without 8% tax
4. Applies an additional factorial-based discount
5. Displays the final price

## Key Concepts Demonstrated

- **Anonymous Functions**: Used for filtering and mapping operations
- **Higher-Order Functions**: Functions that accept or return other functions
- **Recursion**: Factorial calculation and chunk processing
- **Optional Parameters**: Tax rate parameter with default value
- **Functional Programming Patterns**: `map()`, `where()`, `reduce()`, `fold()`
- **Closures**: Functions that capture variables from their surrounding scope

## Running the Program

```bash
dart run main.dart
```

## Sample Output

The program displays:
- Initial shopping cart items
- Filtered items (above $10)
- Discounted prices
- Totals with and without tax
- Factorial-based discount calculation
- Final amount due
- Advanced functional programming demonstrations

## Code Structure

- `applyDiscount()`: Applies percentage discount to all items
- `calculateTotal()`: Sums items with optional tax
- `factorial()`: Recursive factorial calculation
- `applyFactorialDiscount()`: Applies discount based on item count
- `demonstrateAdvancedFeatures()`: Shows additional functional programming concepts