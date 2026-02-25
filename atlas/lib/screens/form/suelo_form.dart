import 'package:flutter/material.dart';
import '../../widgets/input_biologico.dart';
import '../resultados/resultado_suelo.dart';
import '../../models/familia_biologica.dart';
import '../../services/ia_services.dart';

class SueloForm extends StatefulWidget {
  final String nombreInvestigador;
  const SueloForm({super.key, required this.nombreInvestigador});

  @override
  State<SueloForm> createState() => _SueloFormState();
}

class _SueloFormState extends State<SueloForm> {
  final phController = TextEditingController();
  final condController = TextEditingController();
  final nitroController = TextEditingController();
  final texturaController = TextEditingController();
  final molWeightController = TextEditingController();

  final IAService _iaService = IAService();

  @override
  void dispose() {
    phController.dispose();
    condController.dispose();
    nitroController.dispose();
    texturaController.dispose();
    molWeightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Análisis de Suelo"),
        backgroundColor: Colors.brown.shade800,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            InputBiologico(label: "pH del Suelo", controller: phController, icon: Icons.science, hint: "Ej: 5.8"),
            InputBiologico(label: "Conductividad", controller: condController, icon: Icons.bolt, hint: "Ej: 1.2"),
            InputBiologico(label: "Nitrógeno", controller: nitroController, icon: Icons.grass, hint: "Ej: 1.2"),
            InputBiologico(label: "Textura", controller: texturaController, icon: Icons.landscape, hint: "Ej: 2.5"),
            InputBiologico(label: "Peso Molecular", controller: molWeightController, icon: Icons.monitor_weight, hint: "Ej: 180.1"),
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
        backgroundColor: Colors.brown.shade800,
        minimumSize: const Size(double.infinity, 55),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      onPressed: _procesarPrediccion,
      child: const Text("REALIZAR PREDICCIÓN", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }

  Future<void> _procesarPrediccion() async {
    // Validar que no haya campos vacíos
    if (phController.text.isEmpty || condController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Por favor rellene los campos")));
      return;
    }

    showDialog(context: context, barrierDismissible: false, builder: (context) => const Center(child: CircularProgressIndicator()));

    try {
      final Map<String, dynamic> datosSuelo = {
        "ph": phController.text.trim(),
        "conductividad": condController.text.trim(),
        "nitrogeno": nitroController.text.trim(),
        "textura": texturaController.text.trim(),
        "peso_molecular": molWeightController.text.trim(),
      };

      FamiliaBiologica resultadoReal = await _iaService.realizarPrediccion("suelo", datosSuelo);

      if (mounted) {
        Navigator.pop(context); // Quitar loading
        Navigator.push(context, MaterialPageRoute(builder: (context) => ResultadoSuelo(nombreInvestigador: widget.nombreInvestigador, resultado: resultadoReal)));
      }
    } catch (e) {
      if (mounted) {
        Navigator.pop(context); // Quitar loading
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Error: $e"),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 5),
        ));
      }
    }
  }
}