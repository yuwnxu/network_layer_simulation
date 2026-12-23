// API игр
// Автор создания: 1
// Дата создания: 23-12-2026

import 'dart:convert';
import 'package:network_layer/data/api_client.dart';
import 'package:network_layer/data/models.dart';

// Класс для взаимодествия с играми
// Автор создания: 1
// Дата создания: 23-12-2026

class GameApi {
  final ApiClient client; // Сетевой клиент

  GameApi(this.client);

  // Создание игры
  Future<GameDto> createGame(String title, String category, String startAt) async {
    var response = await client.post('/games', {'title': title, 'category': category, 'startAt': startAt});
    var result = GameDto.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    return result;
  }

  // Получение информации об игре
  Future<GameDto> getGame(String id) async {
    var response = await client.get('/games/${Uri.encodeComponent(id)}');
    var result = GameDto.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    return result;
  }

  // Подключение к игре
  Future<GameDto> joinGame(String id) async {
    var response = await client.post('/games/${Uri.encodeComponent(id)}/join', {});
    var result = GameDto.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    return result;
  }

  // Сохранение результата игры
  Future<void> saveResult(String id, int score, int seconds) async {
    await client.post('/games/${Uri.encodeComponent(id)}/result', {'score': score, 'seconds': seconds});
  }
}
