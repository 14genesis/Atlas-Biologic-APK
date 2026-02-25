import 'package:flutter/material.dart';
import '../../widgets/input_biologico.dart';
import '../../models/familia_biologica.dart';
import '../../services/ia_services.dart';
// Importa la pantalla de resultados que creamos
import '../resultados/resultado_morfologica.dart';

class MorfologiaForm extends StatefulWidget {
  final String nombreInvestigador;
  const MorfologiaForm({super.key, required this.nombreInvestigador});

  @override
  State<MorfologiaForm> createState() => _MorfologiaFormState();
}

class _MorfologiaFormState extends State<MorfologiaForm> {
  final atController = TextEditingController();
  final atSkewController = TextEditingController();
  final shannonController = TextEditingController();
  final gcController = TextEditingController();
  final gcSkewController = TextEditingController();

  final IAService _iaService = IAService();

  @override
  void dispose() {
    atController.dispose();
    atSkewController.dispose();
    shannonController.dispose();
    gcController.dispose();
    gcSkewController.dispose();
    super.dispose();
  }

  Future<void> _procesarMorfologia() async {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator())
      );

   try {
         final Map<String, dynamic> datos = {
           "at": atController.text.trim(),
           "at_skew": atSkewController.text.trim(),
           "shannon": shannonController.text.trim(),
           "gc": gcController.text.trim(),
           "gc_skew": gcSkewController.text.trim(),
           "variable_extra": "0.0",
         };

         // 1. Obtener la respuesta de la IA
         FamiliaBiologica res = await _iaService.realizarPrediccion("morfologia", datos);

         if (mounted) {
           Navigator.pop(context); // Cerrar el loading

           // 2. NAVEGACIÓN: Aquí llamamos a tu pantalla de resultados
           Navigator.push(
             context,
             MaterialPageRoute(
               builder: (context) => ResultadoMorfologica(
                 nombreInvestigador: widget.nombreInvestigador, // Nombre del investigador
                 resultado: res, // Objeto con nombre, confianza y descripción
               ),
             ),
           );
         }
       } catch (e) {
         if (mounted) {
           Navigator.pop(context); // Cerrar el loading
           ScaffoldMessenger.of(context).showSnackBar(
             SnackBar(
               content: Text("Error: ${e.toString().replaceAll("Exception:", "").trim()}"),
               backgroundColor: Colors.red
             )
           );
         }
       }
     }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Análisis Morfológico"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            InputBiologico(label: "AT %", controller: atController, icon: Icons.biotech, hint: "Ej: 45.2"),
            InputBiologico(label: "AT Skew", controller: atSkewController, icon: Icons.show_chart, hint: "Ej: 0.12"),
            InputBiologico(label: "Entropía Shannon", controller: shannonController, icon: Icons.analytics, hint: "Ej: 3.5"),
            InputBiologico(label: "GC %", controller: gcController, icon: Icons.science, hint: "Ej: 54.8"),
            InputBiologico(label: "GC Skew", controller: gcSkewController, icon: Icons.query_stats, hint: "Ej: -0.05"),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
              ),
              onPressed: _procesarMorfologia,
              child: const Text(
                "PREDECIR MORFOLOGÍA",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
              )
            )
          ],
        ),
      ),
    );
  }
}