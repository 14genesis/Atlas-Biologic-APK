import 'package:flutter/material.dart';
import '../../models/familia_biologica.dart';

class ResultadoEcologica extends StatelessWidget {
  final String nombreInvestigador;
  final FamiliaBiologica resultado;

  const ResultadoEcologica({
    super.key,
    required this.nombreInvestigador,
    required this.resultado,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informe Ecológico'),
        backgroundColor: Colors.teal.shade900,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildHeaderCard(),
            const SizedBox(height: 25),
            _buildConfidenceSection(),
            const SizedBox(height: 25),
            _buildDataCard(
              "Detalles de la Especie / Taxa",
              resultado.descripcion,
              Icons.nature_people_outlined,
              Colors.teal.shade700,
            ),
            const SizedBox(height: 20),
            _buildInvestigadorCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.teal.shade900, Colors.teal.shade600],
        ),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          const Text('TAXA IDENTIFICADA', style: TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 10),
          Text(
            resultado.nombre,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const Divider(color: Colors.white24, height: 40),
          const Icon(Icons.eco_rounded, color: Colors.white, size: 40),
        ],
      ),
    );
  }

  Widget _buildConfidenceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Precisión Ecológica", style: TextStyle(fontWeight: FontWeight.bold)),
            Text("${(resultado.confianza * 100).toStringAsFixed(1)}%",
                style: TextStyle(color: Colors.teal.shade900, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: resultado.confianza,
          backgroundColor: Colors.teal.shade50,
          color: Colors.teal.shade700,
          minHeight: 12,
        ),
      ],
    );
  }

  Widget _buildDataCard(String title, String content, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(content, style: TextStyle(color: Colors.grey.shade800, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvestigadorCard() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      color: Colors.grey.shade50,
      child: ListTile(
        leading: const Icon(Icons.person, color: Colors.blueGrey),
        title: const Text("Responsable de Campo", style: TextStyle(fontSize: 12)),
        subtitle: Text(nombreInvestigador, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}