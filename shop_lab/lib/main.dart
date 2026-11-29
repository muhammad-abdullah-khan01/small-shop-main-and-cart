import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_model.dart';
const Color navy = Color(0xFF243247);
const Color orange = Color(0xFFFF9854);
const Color cream = Color(0xFFF7F6F2);
const Color muted = Color(0xFF858B95);
// Product information
const products = [
  Product('Book', 30),
  Product('Headphones', 80),
  Product('Pen', 5),
  Product('Bag', 45),
];

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CartModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple Shop',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: orange,
          primary: navy,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: cream,
          foregroundColor: navy,
          elevation: 0,
        ),
      ),
      home: const ProductsScreen(),
    );
  }
}

// Product icon
IconData getProductIcon(String name) {
  switch (name) {
    case 'Book':
      return Icons.menu_book_rounded;
    case 'Headphones':
      return Icons.headphones_rounded;
    case 'Pen':
      return Icons.edit_rounded;
    case 'Bag':
      return Icons.shopping_bag_rounded;
    default:
      return Icons.shopping_bag;
  }
}

// Product color
Color getProductColor(String name) {
  switch (name) {
    case 'Book':
      return const Color(0xFFE8E0F7);
    case 'Headphones':
      return const Color(0xFFDDEBF7);
    case 'Pen':
      return const Color(0xFFFFE9D9);
    case 'Bag':
      return const Color(0xFFE4EBDD);
    default:
      return Colors.grey.shade200;
  }
}

// ---------------- PRODUCTS SCREEN ----------------

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<CartModel>().count;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Simple Shop',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CartScreen(),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.shopping_cart_outlined,
                      color: navy,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '$count',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: navy,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Welcome section
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: navy,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'YOUR LITTLE SHOP',
                  style: TextStyle(
                    color: orange,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Find something\nnice today.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    height: 1.3,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Simple things, better shopping.',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // Section heading
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Our Products',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: navy,
                ),
              ),
              Text(
                '4 items',
                style: TextStyle(
                  color: muted,
                  fontSize: 13,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Product cards
          for (final p in products)
            ProductCard(product: p),

          const SizedBox(height: 15),

          const Center(
            child: Text(
              'Thank you for shopping with us!',
              style: TextStyle(
                color: muted,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- PRODUCT CARD ----------------

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          // Product icon
          Container(
            height: 68,
            width: 68,
            decoration: BoxDecoration(
              color: getProductColor(product.name),
              borderRadius: BorderRadius.circular(17),
            ),
            child: Icon(
              getProductIcon(product.name),
              size: 32,
              color: navy,
            ),
          ),

          const SizedBox(width: 14),

          // Product details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    color: navy,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: orange,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),

          // Add button
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: navy,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 13,
                vertical: 11,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              context.read<CartModel>().add(product);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${product.name} added to cart'),
                  duration: const Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('Add +'),
          ),
        ],
      ),
    );
  }
}

// ---------------- CART SCREEN ----------------

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartModel>();

    final subtotal = cart.items.fold(
      0.0,
      (sum, p) => sum + p.price,
    );

    final discount = subtotal >= 200
        ? 20
        : subtotal > 100
            ? 10
            : 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Cart',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: cart.items.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: const BoxDecoration(
                      color: Color(0xFFE8E0F7),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.shopping_cart_outlined,
                      size: 55,
                      color: navy,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Your cart is empty!',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: navy,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Add some products to get started.',
                    style: TextStyle(color: muted),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: navy,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Start Shopping'),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(18),
                    children: [
                      Text(
                        '${cart.count} items in your cart',
                        style: const TextStyle(
                          color: muted,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 15),

                      for (final p in cart.items)
                        Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(13),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: 55,
                                width: 55,
                                decoration: BoxDecoration(
                                  color: getProductColor(p.name),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(
                                  getProductIcon(p.name),
                                  color: navy,
                                  size: 27,
                                ),
                              ),
                              const SizedBox(width: 13),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      p.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: navy,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      '\$${p.price.toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        color: orange,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              IconButton(
                                onPressed: () {
                                  context
                                      .read<CartModel>()
                                      .remove(p);

                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text('Removed'),
                                      behavior:
                                          SnackBarBehavior.floating,
                                      duration: Duration(seconds: 1),
                                    ),
                                  );
                                },
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.redAccent,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),

                // Price summary
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(25),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Order Summary',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: navy,
                        ),
                      ),

                      const SizedBox(height: 17),

                      priceRow(
                        'Subtotal',
                        '\$${subtotal.toStringAsFixed(2)}',
                      ),

                      const SizedBox(height: 10),

                      priceRow(
                        'Discount ($discount%)',
                        '-\$${(subtotal - cart.total).toStringAsFixed(2)}',
                        valueColor: Colors.green,
                      ),

                      const Divider(height: 25),

                      priceRow(
                        'Total Amount',
                        '\$${cart.total.toStringAsFixed(2)}',
                        bold: true,
                      ),

                      const SizedBox(height: 18),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: navy,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Center(
                          child: Text(
                            'Shopping Cart Updated ✓',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

// Price row widget
Widget priceRow(
  String title,
  String value, {
  bool bold = false,
  Color? valueColor,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: TextStyle(
          color: bold ? navy : muted,
          fontSize: bold ? 17 : 14,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      Text(
        value,
        style: TextStyle(
          color: valueColor ?? navy,
          fontSize: bold ? 19 : 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  );
}
