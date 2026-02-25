class FamiliaBiologica {
  final String nombre;
  final double confianza;
  final String descripcion;

  FamiliaBiologica({
    required this.nombre,
    required this.confianza,
    this.descripcion = "",
  });

  // Este método toma el mapa de datos que viene de tu IAService
  factory FamiliaBiologica.fromJson(Map<String, dynamic> json) {
    return FamiliaBiologica(
      // Mapea los nombres de las llaves que devuelve tu backend (FastAPI/Python)
      nombre: json['resultado'] ?? 'Desconocido',
      // Aseguramos que el valor de confianza sea double, incluso si viene como int
      confianza: (json['confianza'] ?? 0.0).toDouble(),
      descripcion: json['descripcion'] ?? "Análisis completado.",
    );
  }
}