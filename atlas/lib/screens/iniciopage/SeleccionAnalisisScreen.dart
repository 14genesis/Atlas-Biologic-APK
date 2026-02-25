import 'package:flutter/material.dart';

// Importaciones actualizadas según tu estructura de carpetas real
// Se cambió 'morfologia_form.dart' por 'morfologia_screen.dart' para coincidir con tu imagen
import '../form/morfologia_screen.dart';
import '../form/genetica_form.dart';
import '../form/ecologica_form.dart';
import '../form/suelo_form.dart';

class SeleccionAnalisisScreen extends StatelessWidget {
  final String nombreInvestigador;

  const SeleccionAnalisisScreen({super.key, required this.nombreInvestigador});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.green.shade50, Colors.white],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  color: Colors.green.shade900,
                ),
                const SizedBox(height: 10),
                Text(
                  'Panel de Control',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Colors.green.shade900
                  ),
                ),
                const Text(
                  'Seleccione la dimensión del estudio:',
                  style: TextStyle(fontSize: 16, color: Colors.blueGrey),
                ),
                const SizedBox(height: 30),

                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    children: [
                      // NOTA: Asegúrate de que dentro de 'morfologia_screen.dart'
                      // la clase se llame 'MorfologiaForm'
                      _buildCategoryCard(context, 'Morfología', Icons.lens_blur_rounded, Colors.green,
                        MorfologiaForm(nombreInvestigador: nombreInvestigador)),

                      _buildCategoryCard(context, 'Genética', Icons.biotech_rounded, Colors.blue,
                        GeneticaForm(nombreInvestigador: nombreInvestigador)),

                      _buildCategoryCard(context, 'Ecología', Icons.eco_rounded, Colors.teal,
                        EcologicaForm(nombreInvestigador: nombreInvestigador)),

                      _buildCategoryCard(context, 'Suelo', Icons.terrain_rounded, Colors.brown,
                        SueloForm(nombreInvestigador: nombreInvestigador)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, String titulo, IconData icono, Color color, Widget destination) {
    return InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => destination)),
      borderRadius: BorderRadius.circular(25),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 15,
              offset: const Offset(0, 8),
            )
          ],
          border: Border.all(color: color.withOpacity(0.1), width: 2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: color.withOpacity(0.1),
              child: Icon(icono, size: 35, color: color),
            ),
            const SizedBox(height: 15),
            Text(
              titulo,
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: Colors.grey.shade800)
            ),
          ],
        ),
      ),
    );
  }
}