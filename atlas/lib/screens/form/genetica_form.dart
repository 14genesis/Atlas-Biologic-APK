import 'package:flutter/material.dart';
import '../../widgets/input_biologico.dart';
import '../resultados/resultado_genetica.dart';
import '../../models/familia_biologica.dart';
import '../../services/ia_services.dart';

class GeneticaForm extends StatefulWidget {
  final String nombreInvestigador;
  const GeneticaForm({super.key, required this.nombreInvestigador});

  @override
  State<GeneticaForm> createState() => _GeneticaFormState();
}

class _GeneticaFormState extends State<GeneticaForm> {
  final longitudController = TextEditingController();
  final atController = TextEditingController();
  final gcController = TextEditingController();

  final IAService _iaService = IAService();

  @override
  void dispose() {
    longitudController.dispose();
    atController.dispose();
    gcController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Análisis Genético"),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            InputBiologico(
              label: "Longitud (bp)",
              controller: longitudController,
              icon: Icons.straighten,
              hint: "Ej: 1500"
            ),
            InputBiologico(
              label: "Contenido AT %",
              controller: atController,
              // CORRECCIÓN: Icons.dna no existe en Material Icons.
              // Se reemplaza por Icons.biotech o Icons.science.
              icon: Icons.biotech,
              hint: "Ej: 45.2"
            ),
            InputBiologico(
              label: "Contenido GC %",
              controller: gcController,
              icon: Icons.science_outlined,
              hint: "Ej: 54.8"
            ),
            const SizedBox(height: 30),
            _buildSubmitButton()
          ],
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue.shade800,
        minimumSize: const Size(double.infinity, 55),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
      ),
      onPressed: _procesarPrediccion,
      child: const Text(
        "REALIZAR PREDICCIÓN GENÉTICA",
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
      ),
    );
  }

  Future<void> _procesarPrediccion() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      // Sincronización con las llaves técnicas del backend
      final Map<String, dynamic> datosParaBackend = {
        "longitud_bp": longitudController.text.trim(),
        "at_%": atController.text.trim(),
        "gc_%": gcController.text.trim(),
      };

      // Petición al endpoint @app.post("/predict/genetica")
      FamiliaBiologica resultadoReal = await _iaService.realizarPrediccion(
        "genetica",
        datosParaBackend
      );

      if (mounted) {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ResultadoGenetica(
              nombreInvestigador: widget.nombreInvestigador,
              resultado: resultadoReal,
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error: ${e.toString().replaceAll("Exception:", "").trim()}"),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}