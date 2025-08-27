import 'package:flutter/material.dart';

void main() {
  runApp(const MyEcommerceApp());
}

class MyEcommerceApp extends StatelessWidget {
  const MyEcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-commerce App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        primaryColor: Colors.red,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedCategory = 0;
  int currentIndex = 0;

  final List<String> categories = ["Fast Food", "Fruits", "Drinks", "Veg"];

  final List<Map<String, dynamic>> products = [
    {
      "name": "Zinger Burger",
      "price": 32,
      "oldPrice": 50,
      "rating": 4.5,
      "image":
          "data:image/jpeg;base64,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"
    },
    {
      "name": "Pizza",
      "price": 32,
      "oldPrice": 40,
      "rating": 4.0,
      "image":
          "data:image/jpeg;base64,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"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // === APP BAR ===
      appBar: AppBar(
        title: const Text(
          "Home",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black),
          onPressed: () {},
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_none, color: Colors.black),
          )
        ],
      ),

      // === BODY ===
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // === SEARCH BAR ===
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search...",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                ),
              ),
            ),

            // === BANNER ===
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.red[300],
                  borderRadius: BorderRadius.circular(16),
                  image: const DecorationImage(
                    image: NetworkImage(
                        "https://img.freepik.com/free-photo/healthy-food-background-studio-photo-different-fruits-vegetables-white-table-healthy-lifestyle-concept_639032-291.jpg"),
                    fit: BoxFit.cover,
                    opacity: 0.4,
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Grocery Shopping App\nGet 20% Off",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            // === CATEGORY ===
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Find by Category",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text("See All"),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(categories[index]),
                      selected: selectedCategory == index,
                      selectedColor: Colors.red[300],
                      onSelected: (value) {
                        setState(() {
                          selectedCategory = index;
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            // === PRODUCT LIST ===
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Fast Food",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: products.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisExtent: 250,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(16),
                              ),
                              child: Image.network(
                                product["image"],
                                height: 120,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product["name"],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Text(
                                        "\$${product["price"]}",
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        "\$${product["oldPrice"]}",
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                          decoration:
                                              TextDecoration.lineThrough,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Icon(Icons.star,
                                          color: Colors.amber[700], size: 16),
                                      const SizedBox(width: 3),
                                      Text("${product["rating"]}"),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red[300],
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                      ),
                                      child: const Text("Add to Cart"),
                                    ),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            )
          ],
        ),
      ),

      // === BOTTOM NAV BAR ===
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.red[300],
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorite"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}