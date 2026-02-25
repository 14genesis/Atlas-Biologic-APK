import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBService {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'atlas_biologico.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // CORRECCIÓN: Se agrega la columna 'tipo_analisis' para saber si fue
        // Morfología, Genética, Suelo o Ecología.
        await db.execute('''
          CREATE TABLE historial (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            investigador TEXT,
            tipo_analisis TEXT,
            resultado TEXT,
            confianza REAL,
            fecha TEXT
          )
        ''');
      },
    );
  }

  // OPTIMIZACIÓN: Se añaden parámetros para ser más flexible con tus formularios
  static Future<void> guardarResultado({
    required String nombre,
    required String tipo,
    required String resultado,
    double confianza = 0.0
  }) async {
    final db = await database;
    await db.insert('historial', {
      'investigador': nombre,
      'tipo_analisis': tipo,
      'resultado': resultado,
      'confianza': confianza,
      'fecha': DateTime.now().toIso8601String(), // Mejor formato para fechas
    });
  }

  static Future<List<Map<String, dynamic>>> obtenerConsultas(String investigador) async {
    final db = await database;
    return await db.query(
      'historial',
      where: 'investigador = ?',
      whereArgs: [investigador],
      orderBy: 'id DESC',
    );
  }

  // Útil para la pantalla de "Historial de Análisis"
  static Future<List<Map<String, dynamic>>> obtenerTodoElHistorial() async {
    final db = await database;
    return await db.query('historial', orderBy: 'id DESC');
  }
}