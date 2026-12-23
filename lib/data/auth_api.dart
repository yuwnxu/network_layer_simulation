// Api авторизации
// Автор создания: 1
// Дата создания: 23-12-2026

import 'dart:convert';
import 'package:network_layer/data/api_client.dart';
import 'package:network_layer/data/models.dart';

// Класс для авторизации, регистрации и выхода
// Автор создания: 1
// Дата создания: 23-12-2026
class AuthApi {
  final ApiClient client; // Сетевой клиент

  AuthApi(this.client);

  // Авторизация пользователя
  Future<AuthResultDto> login(String email, String password) async {
    var response = await client.post('/auth/login', {'email': email, 'password': password});
    var result = AuthResultDto.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    client.setToken(result.token);
    return result;
  }

  // Регистрация пользователя
  Future<AuthResultDto> register(String name, String email, String password) async {
    var response = await client.post('/auth/register', {'name': name, 'email': email, 'password': password});
    var result = AuthResultDto.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    client.setToken(result.token);
    return result;
  }

  // Выход пользователя
  Future<void> logout() async {
    await client.post('/auth/logout', {});
  }
}
