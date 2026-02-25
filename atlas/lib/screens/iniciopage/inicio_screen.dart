import 'package:flutter/material.dart';
import '../consulta/historial_screen.dart';
// Importación corregida con el punto y coma faltante
import 'SeleccionAnalisisScreen.dart';

class InicioScreen extends StatefulWidget {
  const InicioScreen({super.key});

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  final TextEditingController _nombreController = TextEditingController();
  bool _usuarioIdentificado = false;

  @override
  void dispose() {
    _nombreController.dispose();
    super.dispose();
  }

  void _manejarIngreso() {
    if (_nombreController.text.trim().isNotEmpty) {
      setState(() => _usuarioIdentificado = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.green.shade900, Colors.green.shade600],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.biotech_rounded, size: 80, color: Colors.white),
              const SizedBox(height: 20),
              Text(
                _usuarioIdentificado
                    ? '¡Bienvenido/a!\nInvestigador/a ${_nombreController.text}'
                    : 'BIENVENIDO A ATLAS',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 40),
              if (!_usuarioIdentificado) ...[
                _buildInputNombre(),
              ] else ...[
                _buildMenuPrincipal(context),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputNombre() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: TextField(
            controller: _nombreController,
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white.withOpacity(0.9),
              hintText: 'Ingrese su nombre',
              prefixIcon: const Icon(Icons.person, color: Colors.green),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.green.shade900,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
          ),
          onPressed: _manejarIngreso,
          child: const Text('INGRESAR', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildMenuPrincipal(BuildContext context) {
    return Column(
      children: [
        _buildMenuButton(
          context,
          'NUEVO MUESTREO',
          Icons.add_chart_rounded,
          () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SeleccionAnalisisScreen(
                nombreInvestigador: _nombreController.text,
              ),
            ),
          ),
        ),
        const SizedBox(height: 15),
        _buildMenuButton(
          context,
          'HISTORIAL DE ANÁLISIS',
          Icons.history_edu_rounded,
          () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HistorialScreen(
                nombreInvestigador: _nombreController.text,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        TextButton(
          onPressed: () => setState(() => _usuarioIdentificado = false),
          child: const Text('Cerrar Sesión', style: TextStyle(color: Colors.white70)),
        ),
      ],
    );
  }

  Widget _buildMenuButton(BuildContext context, String label, IconData icon, VoidCallback onTap) {
    return SizedBox(
      width: 280,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.green.shade900,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 5,
        ),
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    );
  }
}