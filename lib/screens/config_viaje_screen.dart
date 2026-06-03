import 'package:flutter/material.dart';

class ConfigViajeScreen extends StatefulWidget {
  const ConfigViajeScreen({super.key});

  @override
  State<ConfigViajeScreen> createState() => _ConfigViajeScreenState();
}

class _ConfigViajeScreenState extends State<ConfigViajeScreen> {
  final TextEditingController _presupuestoController = TextEditingController();
  int _adultos = 1;
  bool _conNinos = false;
  int _ninos = 0;

  void _irARecomendaciones(Map<String, dynamic> args) {
    if (_presupuestoController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ingresa tu presupuesto')));
      return;
    }

    final double? presupuesto = double.tryParse(_presupuestoController.text);
    if (presupuesto == null || presupuesto <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ingresa un presupuesto válido')));
      return;
    }

    Navigator.pushNamed(context, '/recomendaciones', arguments: {
      'token': args['token'],
      'nickname': args['nickname'],
      'presupuesto': presupuesto,
      'personas': _adultos + (_conNinos ? _ninos : 0),
    });
  }

  @override
  Widget build(BuildContext context) {
    // Recibir los argumentos que mandamos desde el Login
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(title: Text('Hola, ${args['nickname']}')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('💰 Presupuesto (COP)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _presupuestoController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Ej. 1500000'),
                    ),
                  ],
                ),
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('👥 Adultos', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Row(
                      children: [
                        IconButton(icon: const Icon(Icons.remove_circle), onPressed: () => setState(() => _adultos = _adultos > 1 ? _adultos - 1 : 1)),
                        Text('$_adultos', style: const TextStyle(fontSize: 18)),
                        IconButton(icon: const Icon(Icons.add_circle), onPressed: () => setState(() => _adultos++)),
                      ],
                    )
                  ],
                ),
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('🧒 ¿Viaja con niños?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        Switch(value: _conNinos, onChanged: (val) => setState(() => _conNinos = val)),
                      ],
                    ),
                    if (_conNinos)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(icon: const Icon(Icons.remove_circle), onPressed: () => setState(() => _ninos = _ninos > 0 ? _ninos - 1 : 0)),
                          Text('$_ninos Niño(s)', style: const TextStyle(fontSize: 16)),
                          IconButton(icon: const Icon(Icons.add_circle), onPressed: () => setState(() => _ninos++)),
                        ],
                      )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1A6B9A), foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 50)),
              onPressed: () => _irARecomendaciones(args),
              child: const Text('Generar Recomendaciones IA', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}