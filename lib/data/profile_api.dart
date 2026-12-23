// Api профиля
// Автор создания: 1
// Дата создания: 23-12-2026

import 'dart:convert';
import 'package:network_layer/data/api_client.dart';
import 'package:network_layer/data/models.dart';

// Класс для взаимодействия с профилем пользователя
// Автор создания: 1
// Дата создания: 23-12-2026
class ProfileApi {
  final ApiClient client;

  ProfileApi(this.client); // Сетевой клиент

  // Изменение профиля
  Future<UserDto> changeUser(String id, String name, String email) async {
    var response = await client.put('/users/${Uri.encodeComponent(id)}', {'email': email, 'name': name});
    var result = UserDto.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    return result;
  }

  // Получение профиля
  Future<UserDto> getUser(String id) async {
    var response = await client.get('/users/${Uri.encodeComponent(id)}');
    var result = UserDto.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    return result;
  }

  // Статистика профиля
  Future<StatsDto> getStats(String id) async {
    var response = await client.get('/users/${Uri.encodeComponent(id)}/statistics');
    var result = StatsDto.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    return result;
  }
}
