import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class DetalleLugarScreen extends StatefulWidget {
  const DetalleLugarScreen({super.key});

  @override
  State<DetalleLugarScreen> createState() => _DetalleLugarScreenState();
}

class _DetalleLugarScreenState extends State<DetalleLugarScreen> {
  bool _esFavorito = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _verificarSiEsFavorito();
  }

  Future<void> _verificarSiEsFavorito() async {
    final lugar = ModalRoute.of(context)!.settings.arguments as Map;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList('favoritos') ?? [];
    final existe = raw.any((e) {
      final m = jsonDecode(e) as Map;
      return m['nombre'] == lugar['nombre'];
    });
    setState(() => _esFavorito = existe);
  }

  Future<void> _toggleFavorito(Map lugar) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList('favoritos') ?? [];
    final List<Map<String, dynamic>> lista =
        raw.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();

    if (_esFavorito) {
      lista.removeWhere((e) => e['nombre'] == lugar['nombre']);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Eliminado de favoritos')),
      );
    } else {
      lista.add(Map<String, dynamic>.from(lugar));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('❤️ Añadido a tus lugares favoritos')),
      );
    }

    await prefs.setStringList('favoritos', lista.map((e) => jsonEncode(e)).toList());
    setState(() => _esFavorito = !_esFavorito);
  }

  @override
  Widget build(BuildContext context) {
    final lugar = ModalRoute.of(context)!.settings.arguments as Map;

    return Scaffold(
      appBar: AppBar(
        title: Text(lugar['nombre'] ?? 'Detalle del Lugar'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 220,
              color: Colors.lightBlue[200],
              child: const Center(
                child: Text('🏰✨', style: TextStyle(fontSize: 70)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          lugar['nombre'] ?? 'Nombre no disponible',
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1A6B9A)),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          _esFavorito ? Icons.favorite : Icons.favorite_border,
                          color: Colors.red,
                          size: 30,
                        ),
                        onPressed: () => _toggleFavorito(lugar),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Categoría: ${lugar['categoria'] ?? 'General'}',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600], fontWeight: FontWeight.w500),
                  ),
                  const Divider(height: 30),
                  const Text('📝 Descripción', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(
                    lugar['descripcion'] ?? 'Disfruta de una experiencia única explorando los rincones más icónicos e históricos que la hermosa ciudad de Cartagena de Indias tiene para ofrecerte en este recorrido guiado inteligente.',
                    style: const TextStyle(fontSize: 15, height: 1.4),
                  ),
                  const SizedBox(height: 20),
                  Card(
                    color: Colors.white,
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.attach_money, color: Colors.green),
                              const SizedBox(width: 8),
                              Text(
                                'Precio estimado: \$${lugar['precio_estimated'] ?? lugar['precio_estimado']}',
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          const Row(
                            children: [
                              Icon(Icons.access_time, color: Colors.orange),
                              SizedBox(width: 8),
                              Text('Horario recomendado: 08:00 AM - 06:00 PM'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.amber[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.amber),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.shield, color: Colors.amber, size: 28),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Nivel de Seguridad: ${lugar['nivel_seguridad'] ?? "Normal"}',
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Se aconseja transitar por zonas concurridas y verificar tarifas oficiales antes de consumir.',
                                style: TextStyle(fontSize: 13, color: Colors.black54),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}