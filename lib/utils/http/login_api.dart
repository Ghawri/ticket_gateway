import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LoginApi {
  static const String _baseUrl = "http://192.168.1.40"; // your base url

  static Future<http.Response> login(String username, String password) async {
    debugPrint('Attempting login for user: $username');
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/login'), // your login endpoint
         headers: {
          "Content-Type": "application/json", // 👈 important
        },
        body: jsonEncode({
          "username": username,
          "password": password,
        }),
      );

      if (response.statusCode == 200) {
        var data = response.body;
        debugPrint(data);
        
      }else{
        debugPrint('Login failed with status: ${response.statusCode}');
      }

      return response;
    } catch (e) {
      debugPrint('Login error: $e');
      rethrow;
    }
  }
}
