import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/familia_biologica.dart';

class IAService {
  static const String _baseUrl = 'http://192.168.100.69:8000';

  Future<FamiliaBiologica> realizarPrediccion(String categoria, Map<String, dynamic> datos) async {
    try {
      final url = Uri.parse('$_baseUrl/predict/$categoria');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(datos),
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        return FamiliaBiologica.fromJson(jsonDecode(response.body));
      } else {
        final error = jsonDecode(response.body);
        throw Exception(error['detail'] ?? "Error en el servidor");
      }
    } catch (e) {
      throw Exception("Error de conexión: $e");
    }
  }
}