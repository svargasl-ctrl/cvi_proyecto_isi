import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class FavoritosScreen extends StatefulWidget {
  const FavoritosScreen({super.key});

  @override
  State<FavoritosScreen> createState() => _FavoritosScreenState();
}

class _FavoritosScreenState extends State<FavoritosScreen> {
  List<Map<String, dynamic>> _favoritos = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _cargarFavoritos();
  }

  Future<void> _cargarFavoritos() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList('favoritos') ?? [];
    setState(() {
      _favoritos = raw
          .map((e) => jsonDecode(e) as Map<String, dynamic>)
          .toList();
      _isLoading = false;
    });
  }

  Future<void> _eliminarFavorito(int index) async {
    final prefs = await SharedPreferences.getInstance();
    _favoritos.removeAt(index);
    await prefs.setStringList(
      'favoritos',
      _favoritos.map((e) => jsonEncode(e)).toList(),
    );
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Lugar eliminado de favoritos')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis Lugares Guardados')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _favoritos.isEmpty
              ? const Center(
                  child: Text('Aún no tienes lugares agregados a tus favoritos.'),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _favoritos.length,
                  itemBuilder: (context, index) {
                    final item = _favoritos[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: const CircleAvatar(
                          backgroundColor: Color(0xFF1A6B9A),
                          child: Text('📍', style: TextStyle(fontSize: 18)),
                        ),
                        title: Text(
                          item['nombre'] ?? 'Lugar',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(item['categoria'] ?? ''),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.redAccent),
                          onPressed: () => _eliminarFavorito(index),
                        ),
                        onTap: () {
                          Navigator.pushNamed(context, '/detalle', arguments: item);
                        },
                      ),
                    );
                  },
                ),
    );
  }
}