import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RecomendacionesScreen extends StatefulWidget {
  const RecomendacionesScreen({super.key});

  @override
  State<RecomendacionesScreen> createState() => _RecomendacionesScreenState();
}

class _RecomendacionesScreenState extends State<RecomendacionesScreen> {
  List<dynamic> _lugares = [];
  bool _isLoading = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isLoading) {
      final args = ModalRoute.of(context)!.settings.arguments as Map;
      _fetchRecomendaciones(args['token']);
    }
  }

  Future<void> _fetchRecomendaciones(String token) async {
    try {
      final response = await http.get(
        Uri.parse('http://localhost:3000/api/recomendaciones'),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        setState(() {
          _lugares = jsonDecode(response.body);
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Error al cargar datos de la IA')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resultados Inteligentes')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _lugares.isEmpty
              ? const Center(child: Text('No hay recomendaciones para estos filtros.'))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _lugares.length,
                  itemBuilder: (context, index) {
                    final lugar = _lugares[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          Container(
                            height: 120,
                            color: Colors.lightBlue[100],
                            alignment: Alignment.center,
                            child: const Text('🏞️', style: TextStyle(fontSize: 50)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(lugar['nombre'] ?? 'Lugar', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                    const Text('⭐ 4.8'),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text('Categoría: ${lugar['categoria']}', style: const TextStyle(color: Colors.grey)),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Chip(
                                      label: Text(lugar['apto_ninos'] == true ? '🧒 Apto' : 'Solo Adultos', style: const TextStyle(fontSize: 12, color: Colors.green)),
                                      backgroundColor: Colors.green[50],
                                    ),
                                    const SizedBox(width: 8),
                                    Chip(
                                      label: Text('🛡️ Nivel ${lugar['nivel_seguridad']}', style: const TextStyle(fontSize: 12, color: Colors.blue)),
                                      backgroundColor: Colors.blue[50],
                                    ),
                                  ],
                                ),
                                const Divider(),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('\$${lugar['precio_estimado']}', style: const TextStyle(fontSize: 18, color: Color(0xFF1A6B9A), fontWeight: FontWeight.bold)),
                                    TextButton(
                                      onPressed: () {
                                        // Al pulsar, viajamos a la pantalla de detalle enviando la info del lugar
                                        Navigator.pushNamed(context, '/detalle', arguments: lugar);
                                      },
                                      child: const Text('Ver más'),
                                    )
                                  ],
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}