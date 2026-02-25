import 'package:flutter/material.dart';
import '../../services/db_service.dart';

class HistorialScreen extends StatelessWidget {
  final String nombreInvestigador;
  const HistorialScreen({super.key, required this.nombreInvestigador});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Consultas Realizadas'),
        backgroundColor: Colors.green.shade800,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('HISTORIAL DE INGRESO',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.5)),
                const SizedBox(height: 5),
                Text('INVESTIGADOR/A: $nombreInvestigador',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
              ],
            ),
          ),

          Expanded(
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: DBService.obtenerConsultas(nombreInvestigador),
              builder: (context, snapshot) {
                // 1. Mientras carga los datos
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: Colors.green));
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.folder_open_outlined, size: 80, color: Colors.grey.shade400),
                        const SizedBox(height: 10),
                        Text('No se encontraron análisis previos',
                          style: TextStyle(color: Colors.grey.shade600)),
                      ],
                    ),
                  );
                }

                // 3. Cuando hay datos, construimos la lista
                final historial = snapshot.data!;
                return ListView.builder(
                  padding: const EdgeInsets.all(15),
                  itemCount: historial.length,
                  itemBuilder: (context, index) {
                    final registro = historial[index];
                    return Card(
                      elevation: 3,
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(15),
                        leading: CircleAvatar(
                          backgroundColor: Colors.green.shade100,
                          child: const Icon(Icons.science_rounded, color: Colors.green),
                        ),
                        title: Text(
                          'Familia: ${registro['familia']}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text('Fecha: ${registro['fecha']}'),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.green.shade700,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '${(registro['confianza'] * 100).toStringAsFixed(1)}%',
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}