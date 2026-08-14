/// Formats an integer cents amount (as used throughout the API — see
/// `Product.basePrice`, `Order.total`, etc.) as a currency string.
String formatCents(int cents) => '\$${(cents / 100).toStringAsFixed(2)}';
