import 'package:flutter/material.dart';
import 'pagina4.dart'; // Importante para la navegación a Baterías

class InstrumentosScreen extends StatefulWidget {
  const InstrumentosScreen({super.key});

  @override
  State<InstrumentosScreen> createState() => _InstrumentosScreenState();
}

class _InstrumentosScreenState extends State<InstrumentosScreen> {
  // Variable para controlar la visibilidad del menú lateral manual
  bool _isMenuVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // --- CONTENIDO PRINCIPAL ---
          Column(
            children: [
              AppBar(
                backgroundColor: const Color.fromARGB(255, 53, 109, 103),
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.menu, color: Colors.white),
                  onPressed: () {
                    setState(() {
                      _isMenuVisible = true;
                    });
                  },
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
                actions: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      const Icon(Icons.shopping_cart_outlined,
                          color: Colors.white),
                      Positioned(
                        bottom: 5,
                        child: const Text("225 \$",
                            style:
                                TextStyle(color: Colors.white, fontSize: 10)),
                      )
                    ],
                  ),
                  const SizedBox(width: 15),
                ],
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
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
                        Column(
                          children: [
                            const Text(
                              'MÁS VENDIDOS',
                              style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.2),
                            ),
                            Container(
                              height: 4,
                              width: 150,
                              color: const Color.fromARGB(255, 53, 109, 103),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          childAspectRatio: 0.65,
                          children: [
                            _buildProductCard('Les Paul', '76,699 \$',
                                'https://raw.githubusercontent.com/AndressSandoval/imagenes/refs/heads/main/13301316_800.jpg'),
                            _buildProductCard('Kit de Batería', '10,999 \$',
                                'https://raw.githubusercontent.com/AndressSandoval/imagenes/refs/heads/main/bateria.jpg'),
                            _buildProductCard('Capo traste', '799.99 \$',
                                'https://raw.githubusercontent.com/AndressSandoval/imagenes/refs/heads/main/capo.webp'),
                            _buildProductCard('Bajo eléctrico', '6,449.80 \$',
                                'https://raw.githubusercontent.com/AndressSandoval/imagenes/refs/heads/main/bajo.jpg'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // --- MENÚ LATERAL (Overlay) ---
          if (_isMenuVisible)
            GestureDetector(
              onTap: () => setState(() => _isMenuVisible = false),
              child: Container(
                color: Colors.black45,
                child: Row(
                  children: [
                    Container(
                      width: 250,
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Encabezado del menú igual a la AppBar
                          Container(
                            padding: const EdgeInsets.only(top: 40, bottom: 10),
                            color: const Color.fromARGB(255, 53, 109, 103),
                            child: const Center(
                              child: Text('INSTRUMENTOS',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ),
                          _buildMenuOption(context, 'GUITARRAS'),
                          _buildMenuOption(context, 'BATERÍAS', isBatteries: true),
                          _buildMenuOption(context, 'BAJOS'),
                          _buildMenuOption(context, 'ACCESORIOS'),
                          _buildMenuOption(context, 'SUCURSALES'),
                          _buildMenuOption(context, 'CONTACTO'),
                          const Spacer(),
                          const Divider(),
                          _buildMenuOption(context, 'CARRITO'),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMenuOption(BuildContext context, String title,
      {bool isBatteries = false}) {
    return ListTile(
      title: Text(title,
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
      onTap: () {
        setState(() => _isMenuVisible = false);
        if (isBatteries) {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const BatteriesScreen()));
        }
      },
    );
  }

  Widget _buildProductCard(String name, String price, String imageUrl) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black54),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Image.network(imageUrl, fit: BoxFit.cover),
          ),
          const SizedBox(height: 10),
          Text(name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16)),
          Text(
            price,
            style: const TextStyle(
                color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 5),
          const Text(
            'ver más',
            style:
                TextStyle(decoration: TextDecoration.underline, fontSize: 12),
          ),
        ],
      ),
    );
  }
}