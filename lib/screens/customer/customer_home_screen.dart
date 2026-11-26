
import 'package:flutter/material.dart';
import '../../services/api_service.dart';
import 'product_detail_screen.dart';
import 'cart_screen.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  List products = [];
  List<Map<String, dynamic>> cartItems = [];

  bool isLoading = true;
  String? errorMessage;

  int get cartCount {
    return cartItems.fold<int>(
      0,
      (total, item) => total + (item['quantity'] as int),
    );
  }

  @override
  void initState() {
    super.initState();
    getProducts();
  }

  Future<void> getProducts() async {
    try {
      final response = await ApiService.get('products');

      if (!mounted) return;

      setState(() {
        products = response['data'];
        isLoading = false;
        errorMessage = null;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = error.toString();
      });
    }
  }

  String formatPrice(dynamic price) {
    return 'Rp ${price.toString()}';
  }

  void addToCart(Map<String, dynamic> product) {
    setState(() {
      final index = cartItems.indexWhere(
        (item) => item['id'] == product['id'],
      );

      if (index != -1) {
        cartItems[index]['quantity']++;
      } else {
        cartItems.add(product);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Produk berhasil ditambahkan ke keranjang'),
      ),
    );
  }

  Future<void> openCart() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CartScreen(
          cartItems: cartItems,
        ),
      ),
    );
    if (!mounted) return;
    setState(() {});
  }

  Future<void> openProductDetail(
    Map<String, dynamic> product,
  ) async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(
          product: Map<String, dynamic>.from(product),
        ),
      ),
    );

    if (result != null) {
      addToCart(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'RacikRasa',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: getProducts,
            icon: const Icon(Icons.refresh),
          ),
          IconButton(
            onPressed: openCart,
            icon: Badge(
              label: Text('$cartCount'),
              isLabelVisible: cartCount > 0,
              child: const Icon(Icons.shopping_cart),
            ),
          ),
        ],
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : errorMessage != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(errorMessage!),
                      ElevatedButton(
                        onPressed: getProducts,
                        child: const Text('Coba Lagi'),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: getProducts,
                  child: products.isEmpty
                      ? const Center(
                          child: Text('Belum ada produk'),
                        )
                      : GridView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: products.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.72,
                          ),
                          itemBuilder: (context, index) {
                            final product = products[index];

                            return Card(
                              color: Colors.white,
                              elevation: 2,
                              clipBehavior: Clip.antiAlias,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: InkWell(
                                onTap: () => openProductDetail(
                                  Map<String, dynamic>.from(product),
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        width: double.infinity,
                                        color: const Color(0xFFFFE8D2),
                                        child: const Icon(
                                          Icons.restaurant,
                                          size: 65,
                                          color: Colors.deepOrange,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(10),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            product['category_name'] ?? '',
                                            style: const TextStyle(
                                              color: Colors.deepOrange,
                                              fontSize: 11,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Text(
                                            product['name'] ?? '',
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Text(
                                            formatPrice(product['price']),
                                            style: const TextStyle(
                                              color: Colors.deepOrange,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
    );
  }
}
