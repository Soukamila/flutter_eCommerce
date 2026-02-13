import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int cartCount = 0;

  // Liste des catégories
  final List<String> categories = ["Chaussures", "Vêtements", "Accessoires"];
  String selectedCategory = "Chaussures";

  // Liste des produits
  final List<Map<String, String>> allProducts = [
    {
      "name": "Nike",
      "price": "USD 100",
      "image": "assets/images/nike.jpg",
      "category": "Chaussures",
    },
    {
      "name": "NEW BALANCE",
      "price": "USD 200",
      "image": "assets/images/basket1.jpg",
      "category": "Chaussures",
    },
    {
      "name": "T-shirt Jacket Bleu",
      "price": "USD 50",
      "image": "assets/images/bleu.jpg",
      "category": "Vêtements",
    },
    {
      "name": "Fit Top & Pants",
      "price": "USD 30",
      "image": "assets/images/blanc.jpg",
      "category": "Vêtements",
    },
    {
      "name": "Kit essential",
      "price": "USD 70",
      "image": "assets/images/kit.jpg",
      "category": "Accessoires",
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Filtrer les produits selon la catégorie sélectionnée
    List<Map<String, String>> displayedProducts = allProducts
        .where((p) => p["category"] == selectedCategory)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("E-Boutikoo"),
        backgroundColor: const Color.fromARGB(195, 8, 117, 243),
        leading: PopupMenuButton<String>(
          icon: const Icon(Icons.menu),
          onSelected: (value) {
            if (value == 'Connecter') {
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Connecté !')));
            } else if (value == 'Lis Pwodwi') {
              setState(() {
                selectedCategory = categories.first;
              });
            } else if (value == 'Deconnecter') {
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Déconnecté !')));
            }
          },
          itemBuilder: (BuildContext context) => [
            const PopupMenuItem(
              value: 'Connecter',
              child: Text('Connecter'),
            ),
            const PopupMenuItem(
              value: 'Lis Pwodwi',
              child: Text('Lis Pwodwi'),
            ),
            const PopupMenuItem(
              value: 'Deconnecter',
              child: Text('Deconnecter'),
            ),
          ],
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {},
              ),
              if (cartCount > 0)
                Positioned(
                  right: 5,
                  top: 5,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      cartCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      // Body avec Stack pour le point jaune
      body: Stack(
        children: [
          Column(
            children: [
              // Catégories horizontales
              SizedBox(
                height: 60,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    String category = categories[index];
                    bool isSelected = category == selectedCategory;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.blue : Colors.grey[300],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            category,
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              // Produits
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: GridView.builder(
                    itemCount: displayedProducts.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.7,
                    ),
                    itemBuilder: (context, index) {
                      var product = displayedProducts[index];
                      return ProductCard(
                        name: product["name"]!,
                        price: product["price"]!,
                        image: product["image"]!,
                        onAddToCart: () {
                          setState(() {
                            cartCount++;
                          });
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          // Point jaune flottant en bas à droite de la page
          Positioned(
            bottom: 20,
            right: 20,
            child: Container(
              width: 30,
              height: 50,
              decoration: const BoxDecoration(
                color: Colors.yellow,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class ProductCard extends StatefulWidget {
  final String name;
  final String price;
  final String image;
  final VoidCallback onAddToCart;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.image,
    required this.onAddToCart,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {

  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailPage(
              name: widget.name,
              price: widget.price,
              image: widget.image,
            ),
          ),
        );
      },
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(15),
                ),
                child: Image.asset(
                  widget.image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),

            const SizedBox(height: 8),
            Text(
              widget.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              widget.price,
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),

            // Ligne avec panier et cœur
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
                ),

                IconButton(
                  icon: const Icon(Icons.add_shopping_cart),
                  onPressed: widget.onAddToCart,
                ),
              ],
            ),

          ],
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final String name;
  final String price;
  final String image;

  const DetailPage({
    super.key,
    required this.name,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Center(
                child: Image.asset(
                  image,
                  height: 250,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                price,
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Description du produit :\n\nTennis basses homme/femme. Tige cuir. Coloris blanc/noir. Semelle caoutchouc. Disponible du 36 au 44.",
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Ajouté au panier 🛒"),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text("Ajouter au panier"),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
