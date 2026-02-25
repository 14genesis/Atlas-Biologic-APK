import 'package:flutter/material.dart';
import '../../widgets/input_biologico.dart';
import '../resultados/resultado_ecologica.dart';
import '../../models/familia_biologica.dart';
import '../../services/ia_services.dart';

class EcologicaForm extends StatefulWidget {
  final String nombreInvestigador;
  const EcologicaForm({super.key, required this.nombreInvestigador});

  @override
  State<EcologicaForm> createState() => _EcologicaFormState();
}

class _EcologicaFormState extends State<EcologicaForm> {
  final habitatController = TextEditingController();
  final altitudController = TextEditingController();
  final tempController = TextEditingController();
  final taxaController = TextEditingController();

  final IAService _iaService = IAService();

  @override
  void dispose() {
    habitatController.dispose();
    altitudController.dispose();
    tempController.dispose();
    taxaController.dispose();
    super.dispose();
  }

  Future<void> _procesarPrediccion() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final Map<String, dynamic> datosEcologicos = {
          "habitat": habitatController.text.trim(),     // 'habitat' entra en campos_texto
          "altitud": altitudController.text.trim(),     // 'altitud' se convierte a float
          "temperatura": tempController.text.trim(),   // 'temperatura' se convierte a float
          "taxa": taxaController.text.trim(),
      };

      // Petición al endpoint 'ecologia'
      FamiliaBiologica resultadoReal = await _iaService.realizarPrediccion(
        "ecologia",
        datosEcologicos
      );

      if (mounted) {
        Navigator.pop(context); // Cerrar loading

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ResultadoEcologica(
              nombreInvestigador: widget.nombreInvestigador,
              resultado: resultadoReal,
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        Navigator.pop(context); // Cerrar loading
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Análisis Ecológico"),
        backgroundColor: Colors.teal.shade800,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            InputBiologico(
              label: "Tipo de Hábitat",
              controller: habitatController,
              icon: Icons.forest,
              hint: "Ej: Bosque húmedo"
            ),
            InputBiologico(
              label: "Altitud",
              controller: altitudController,
              icon: Icons.terrain,
              hint: "Ej: 2500"
            ),
            InputBiologico(
              label: "Temperatura",
              controller: tempController,
              icon: Icons.thermostat,
              hint: "Ej: 22"
            ),
            InputBiologico(
              label: "Taxonomía / Vegetación",
              controller: taxaController,
              icon: Icons.eco,
              hint: "Ej: Helechos"
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal.shade800,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
              ),
              onPressed: _procesarPrediccion,
              child: const Text(
                "REALIZAR PREDICCIÓN ECOLÓGICA",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
              ),
            )
          ],
        ),
      ),
    );
  }
}