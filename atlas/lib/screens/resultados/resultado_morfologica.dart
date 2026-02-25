import 'package:flutter/material.dart';
import '../../models/familia_biologica.dart';

class ResultadoMorfologica extends StatelessWidget {
  final String nombreInvestigador;
  final FamiliaBiologica resultado;

  const ResultadoMorfologica({
    super.key,
    required this.nombreInvestigador,
    required this.resultado
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informe Morfológico'),
        backgroundColor: Colors.green.shade900,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildHeaderCard(),
            const SizedBox(height: 25),

            // Sección de Precisión Visual
            _buildPrecisionSection(),

            const SizedBox(height: 25),

            // Detalle del análisis con la descripción real del backend
            _buildDetailCard(
              "Detalles de Identificación",
              resultado.descripcion, // Ahora usa la descripción procesada por la IA
              Icons.biotech_rounded,
              Colors.green.shade700
            ),

            const SizedBox(height: 20),

            // Información del Investigador
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              color: Colors.grey.shade50,
              child: ListTile(
                leading: const Icon(Icons.person_search_rounded, color: Colors.blueGrey),
                title: const Text("Investigador responsable", style: TextStyle(fontSize: 14)),
                subtitle: Text(nombreInvestigador, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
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
          colors: [Colors.green.shade900, Colors.green.shade600]
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Column(
        children: [
          const Text(
            'FAMILIA IDENTIFICADA',
            style: TextStyle(color: Colors.white70, letterSpacing: 1.5, fontSize: 12)
          ),
          const SizedBox(height: 10),
          Text(
            resultado.nombre,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w900 // Uso de peso máximo soportado
            )
          ),
          const Divider(color: Colors.white24, height: 40),
          const Icon(Icons.verified_user_rounded, color: Colors.white, size: 40),
        ],
      ),
    );
  }

  Widget _buildPrecisionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Confianza del Análisis", style: TextStyle(fontWeight: FontWeight.bold)),
            Text("${(resultado.confianza * 100).toStringAsFixed(1)}%",
                style: TextStyle(color: Colors.green.shade900, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: resultado.confianza,
            backgroundColor: Colors.green.shade100,
            color: Colors.green.shade700,
            minHeight: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailCard(String title, String desc, IconData icon, Color color) {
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
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 5),
                Text(desc, style: TextStyle(color: Colors.grey.shade700, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}