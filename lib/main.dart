import 'package:flutter/material.dart';

void main() => runApp(const LDSWApp());

class LDSWApp extends StatelessWidget {
  const LDSWApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LDSW 3.4 – Widgets',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const WidgetsDemoPage(),
    );
  }
}

class WidgetsDemoPage extends StatelessWidget {
  const WidgetsDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LDSW 3.4 – Widgets básicos'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column( // ✅ Column
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text( // ✅ Text
                'Demostración de Text, Row, Column, Stack y Container',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // ---------- CONTAINER 1: tarjeta con padding, margin y decoración
              Container( // ✅ Container
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: const Text(
                  'Este es un Container con padding, borde y radio.',
                  style: TextStyle(fontSize: 16),
                ),
              ),

              // ---------- ROW: distribución horizontal
              Row( // ✅ Row
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: const [
                  _InfoChip(icon: Icons.movie, label: 'Películas'),
                  _InfoChip(icon: Icons.star, label: 'Favoritos'),
                  _InfoChip(icon: Icons.person, label: 'Perfil'),
                ],
              ),
              const SizedBox(height: 16),

              // ---------- STACK: superposición con Positioned
              SizedBox(
                height: 160,
                child: Stack( // ✅ Stack
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.indigo.shade400, Colors.indigo.shade200],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    const Positioned(
                      left: 16,
                      bottom: 16,
                      child: Text(
                        'Banner con Stack',
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 16,
                      top: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: const [BoxShadow(blurRadius: 6, spreadRadius: 1, color: Colors.black12)],
                        ),
                        child: const Text('Nuevo', style: TextStyle(fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // ---------- COLUMN: lista de “cards” vertical con Expanded en Row interno
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column( // ✅ Column de ítems
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Rejilla adaptable (Row + Expanded en Containers):',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(child: _ColorBox(label: 'A')),
                        const SizedBox(width: 8),
                        Expanded(child: _ColorBox(label: 'B')),
                        const SizedBox(width: 8),
                        Expanded(child: _ColorBox(label: 'C')),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(flex: 2, child: _ColorBox(label: 'Ancho x2')),
                        const SizedBox(width: 8),
                        const Expanded(child: _ColorBox(label: 'Normal')),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container( // ✅ Container en Row
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(blurRadius: 4, color: Colors.black12)],
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.blueGrey),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _ColorBox extends StatelessWidget {
  final String label;
  const _ColorBox({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container( // ✅ otro Container con constraints
      height: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.teal.shade200),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
