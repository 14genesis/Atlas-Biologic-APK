import 'package:flutter/material.dart';
// CORRECCIÓN: Subir un nivel y entrar a 'form'
import '../form/resultado_screen.dart';
// CORRECCIÓN: Subir dos niveles para llegar a 'models'
import '../../models/familia_biologica.dart';

class LoadingScreen extends StatefulWidget {
  final String nombreInvestigador;

  const LoadingScreen({super.key, required this.nombreInvestigador});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    // Simulación de procesamiento de IA
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResultadoScreen(
              // Datos de ejemplo para la predicción
              resultado: FamiliaBiologica(nombre: "Glomeraceae", confianza: 0.94),
              nombreInvestigador: widget.nombreInvestigador,
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.green.shade50, Colors.white],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Un indicador de carga más estilizado
            Stack(
              alignment: Alignment.center,
              children: [
                const SizedBox(
                  height: 100,
                  width: 100,
                  child: CircularProgressIndicator(
                    strokeWidth: 8,
                    color: Colors.green,
                    backgroundColor: Color(0xFFE8F5E9),
                  ),
                ),
                Icon(Icons.psychology_outlined, size: 50, color: Colors.green.shade800),
              ],
            ),
            const SizedBox(height: 40),
            Text(
              'PROCESANDO MUESTRA',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: Colors.green.shade900,
                letterSpacing: 2
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Investigador: ${widget.nombreInvestigador}',
              style: TextStyle(color: Colors.grey.shade600, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 30),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: LinearProgressIndicator(
                backgroundColor: Color(0xFFE8F5E9),
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}