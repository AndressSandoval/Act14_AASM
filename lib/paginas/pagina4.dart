import 'package:flutter/material.dart';
import 'pagina5.dart'; // Importante para navegar al detalle

class BatteriesScreen extends StatelessWidget {
  const BatteriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // 1. Barra superior Turquesa idéntica a pagina3.dart
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 53, 109, 103),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'INSTRUMENTOS',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18),
            ),
            const SizedBox(width: 8),
            Image.network(
              'https://raw.githubusercontent.com/AndressSandoval/imagenes/refs/heads/main/unnamed-removebg-preview.png',
              width: 10,
              height: 10,
            ),
          ],
        ),
        actions: const [
          Icon(Icons.music_note, color: Colors.green),
          SizedBox(width: 15),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // 2. Barra de búsqueda idéntica
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'Buscar...',
                    prefixIcon: Icon(Icons.search),
                    suffixIcon: Icon(Icons.apps),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              // 3. Título de Categoría
              Column(
                children: [
                  const Text(
                    'BATERÍAS',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2),
                  ),
                  Container(
                    height: 4,
                    width: 120,
                    color: const Color.fromARGB(255, 53, 109, 103),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 4. Grid de productos de batería
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.65,
                children: [
                  _buildProductCard(
                    context, 
                    'Tarola', 
                    '1,599.89 MNX', 
                    'https://raw.githubusercontent.com/AndressSandoval/iiiii/refs/heads/main/descarga%20(2).jfif'
                  ),
                  _buildProductCard(
                    context, 
                    'Platillo', 
                    '7,299.40 \$', 
                    'https://raw.githubusercontent.com/AndressSandoval/iiiii/refs/heads/main/Zildjian-I-Series-Expression-Cymbal-Pack-1A-2.webp'
                  ),
                  _buildProductCard(
                    context, 
                    'Baquetas', 
                    '89.99 \$', 
                    'https://raw.githubusercontent.com/AndressSandoval/iiiii/refs/heads/main/images%20(3).jfif'
                  ),
                  _buildProductCard(
                    context, 
                    'Bombo', 
                    '9,500.00 \$', 
                    'https://raw.githubusercontent.com/AndressSandoval/iiiii/refs/heads/main/IPSORPL122017B.jpg'
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget de tarjeta que navega a pagina5.dart al hacer clic
  Widget _buildProductCard(BuildContext context, String name, String price, String imageUrl) {
    return GestureDetector(
      onTap: () {
        // CORREGIDO: Pasar los datos a la pantalla de detalle
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProductDetailScreen(name: name, price: price, imageUrl: imageUrl)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black54),
        ),
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Image.network(
                imageUrl, 
                fit: BoxFit.contain,
                // CORREGIDO: Usar un Icono válido y quitar el const
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.music_note, size: 50),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Text(
              price,
              style: const TextStyle(
                  color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 5),
            const Text(
              'ver más',
              style: TextStyle(decoration: TextDecoration.underline, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
