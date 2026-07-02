import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiService {
  static const String baseUrl = 'https://banco-ripley-backend.onrender.com';
  static const String clienteEndpoint = '/cliente';
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // --- Autenticación ---
  Future<Map<String, dynamic>> login(String dni, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl$clienteEndpoint/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'numero_documento': dni, 'password': password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      await _storage.write(key: 'cliente_token', value: data['access_token']);
      return data;
    } else {
      throw Exception('Credenciales inválidas');
    }
  }

  // --- Obtener token ---
  Future<String?> getToken() async {
    return await _storage.read(key: 'cliente_token');
  }

  // --- Obtener perfil del cliente ---
  Future<Map<String, dynamic>> getPerfil() async {
    final token = await getToken();
    if (token == null) throw Exception('No autenticado');

    final response = await http.get(
      Uri.parse('$baseUrl$clienteEndpoint/perfil'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Error al obtener perfil');
    }
  }

  // --- Obtener cuentas de ahorro ---
  Future<List<dynamic>> getCuentas() async {
    final token = await getToken();
    if (token == null) throw Exception('No autenticado');

    final response = await http.get(
      Uri.parse('$baseUrl$clienteEndpoint/cuentas'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Error al obtener cuentas');
    }
  }

  // --- Obtener créditos ---
  Future<List<dynamic>> getCreditos() async {
    final token = await getToken();
    if (token == null) throw Exception('No autenticado');

    final response = await http.get(
      Uri.parse('$baseUrl$clienteEndpoint/creditos'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Error al obtener créditos');
    }
  }

  // --- Registrar solicitud de crédito ---
  Future<Map<String, dynamic>> crearSolicitud(Map<String, dynamic> data) async {
    final token = await getToken();
    if (token == null) throw Exception('No autenticado');

    final response = await http.post(
      Uri.parse(
        '$baseUrl/cliente/solicitudes',
      ), // ✅ CORREGIDO: /cliente/solicitudes
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(data),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      print('❌ Error: ${response.statusCode} - ${response.body}');
      throw Exception('Error al crear solicitud');
    }
  }

  // --- Cerrar sesión ---
  Future<void> logout() async {
    await _storage.delete(key: 'cliente_token');
  }
}
