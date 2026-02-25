import 'package:flutter/material.dart';
import '../../models/familia_biologica.dart';

class ResultadoGenetica extends StatelessWidget {
  final String nombreInvestigador;
  final FamiliaBiologica resultado;

  const ResultadoGenetica({
    super.key,
    required this.nombreInvestigador,
    required this.resultado,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informe Genético'),
        backgroundColor: Colors.blue.shade900,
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
              "Interpretación de Secuencia",
              resultado.descripcion,
              Icons.biotech_rounded,
              Colors.blue.shade700,
            ),
            const SizedBox(height: 20),
            _buildSignatureCard(),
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
          colors: [Colors.blue.shade900, Colors.blue.shade600],
        ),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          const Text('RESULTADO DEL ANÁLISIS', style: TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 10),
          Text(
            resultado.nombre,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const Divider(color: Colors.white24, height: 40),
          const Icon(Icons.verified_user_rounded, color: Colors.white, size: 40),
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
            const Text("Nivel de Confianza", style: TextStyle(fontWeight: FontWeight.bold)),
            Text("${(resultado.confianza * 100).toStringAsFixed(1)}%",
                style: TextStyle(color: Colors.blue.shade900, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: resultado.confianza,
          backgroundColor: Colors.blue.shade50,
          color: Colors.blue.shade700,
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

  Widget _buildSignatureCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.grey.shade50,
      child: ListTile(
        leading: const Icon(Icons.person, color: Colors.blueGrey),
        title: const Text("Analista a cargo", style: TextStyle(fontSize: 12)),
        subtitle: Text(nombreInvestigador, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}