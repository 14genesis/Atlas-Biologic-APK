import 'package:flutter/material.dart';
import '../../models/familia_biologica.dart';

class ResultadoSuelo extends StatelessWidget {
  final String nombreInvestigador;
  final FamiliaBiologica resultado;

  const ResultadoSuelo({super.key, required this.nombreInvestigador, required this.resultado});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informe de Suelo'),
        backgroundColor: Colors.brown.shade800,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildResultTile("Familia Predicha", resultado.nombre, Icons.terrain, Colors.brown),
          const SizedBox(height: 15),
          _buildResultTile("Confianza Química", "${(resultado.confianza * 100).toStringAsFixed(1)}%", Icons.science_outlined, Colors.orange),
          const SizedBox(height: 30),
          const Text("Nota Técnica:", style: TextStyle(fontWeight: FontWeight.bold)),
          Text("El resultado considera el pH y contenido de Nitrógeno ingresado por $nombreInvestigador."),
        ],
      ),
    );
  }

  Widget _buildResultTile(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(15)
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }
}