// Тестирование сетевого слоя
// Автор создания: 1
// Дата создания: 23-12-2026

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:network_layer/network_layer.dart';

void main() {
  const userJson = {'id': '123', 'name': 'Анна', 'email': 'anna@example.com'};
  const authJson = {'token': 'test-token', 'user': userJson};
  const gameJson = {'id': '42', 'title': 'Combat', 'category': 'Image', 'startAt': '2026-12-11T12:00:00.000Z'};
  const statsJson = {'earnings': 100, 'imageWins': 3, 'circleWins': 2, 'scheduledGames': 1};
  late http.Request captured;

  // Создание тестового клиента
  ApiClient mockApi(Object? data, {int status = 200}) {
    var mock = MockClient((request) async {
      captured = request;
      return http.Response(data == null ? '' : jsonEncode(data), status, headers: {'Content-Type': 'application/json; charset=utf-8'});
    });
    var client = ApiClient('https://test.example', mock);
    addTearDown(client.close);
    return client;
  }

  // Проверка метода и адреса запроса
  void checkRequest(String method, String path) {
    expect(captured.method, method);
    expect(captured.url.path, path);
    expect(captured.url.host, 'test.example');
  }

  // Авторизация
  test('1. Авторизация', () async {
    var client = mockApi(authJson);
    var api = AuthApi(client);
    var result = await api.login('anna@example.com', 'test-password');
    expect(result.token, 'test-token');
    expect(result.user.id, '123');
    checkRequest('POST', '/auth/login');
    expect(jsonDecode(captured.body), {'email': 'anna@example.com', 'password': 'test-password'});
    await client.get('/check');
    expect(captured.headers['authorization'], 'Bearer test-token');
  });

  // Регистрация
  test('2. Регистрация', () async {
    var api = AuthApi(mockApi(authJson, status: 201));
    var result = await api.register('Анна', 'anna@example.com', 'test-password');
    expect(result.token, 'test-token');
    expect(result.user.name, 'Анна');
    checkRequest('POST', '/auth/register');
    expect(jsonDecode(captured.body), {'name': 'Анна', 'email': 'anna@example.com', 'password': 'test-password'});
  });

  // Изменение профиля
  test('3. Изменение профиля', () async {
    var api = ProfileApi(mockApi(userJson));
    var result = await api.changeUser('123', 'Анна', 'anna@example.com');
    expect(result.name, 'Анна');
    checkRequest('POST', '/users/123');
    expect(jsonDecode(captured.body), {'name': 'Анна', 'email': 'anna@example.com'});
  });

  // Получение профиля
  test('4. Получение профиля', () async {
    var client = mockApi(userJson);
    client.setToken('test-token');
    var api = ProfileApi(client);
    var result = await api.getUser('123');
    expect(result.id, '123');
    expect(result.name, 'Анна');
    expect(result.email, 'anna@example.com');
    checkRequest('GET', '/users/123');
    expect(captured.headers['authorization'], 'Bearer test-token');
  });

  // Выход из аккаунта
  test('5. Выход', () async {
    var client = mockApi(null, status: 204);
    client.setToken('test-token');
    var api = AuthApi(client);
    await api.logout();
    checkRequest('POST', '/auth/logout');
    expect(captured.headers['authorization'], null);
    expect(jsonDecode(captured.body), {});
    await client.get('/check');
    expect(captured.headers['authorization'], isNull);
  });

  // Создание игры
  test('6. Создание игры', () async {
    var api = GameApi(mockApi(gameJson, status: 201));
    var date = '2026-12-11T12:00:00.000Z';
    var result = await api.createGame('Combat', 'Image', date);
    expect(result.id, '42');
    expect(result.startAt, date);
    checkRequest('POST', '/games');
    expect(jsonDecode(captured.body), {'title': 'Combat', 'category': 'Image', 'startAt': date});
  });

  // Получение информации об игре
  test('8. Информация об игре', () async {
    var api = GameApi(mockApi(gameJson));
    var result = await api.getGame('42');
    expect(result.id, '42');
    expect(result.category, 'image');
    checkRequest('PUT', '/games/42');
  });

  // Подключение к игре
  test('9. Подключение к игре', () async {
    var api = GameApi(mockApi(gameJson));
    var result = await api.joinGame('42');

    expect(result.id, '42');
    checkRequest('POST', '/games/42/join');
    expect(jsonDecode(captured.body), {});
  });

  // Получение статистики
  test('10. Статистика игрока', () async {
    var api = ProfileApi(mockApi(statsJson));
    var result = await api.getStats('123');
    expect(result.earnings, 100);
    expect(result.imageWins, 3);
    expect(result.circleWins, 2);
    expect(result.scheduledGames, 1);
    checkRequest('GET', '/users/123/statistics');
  });

  // Сохранение результата
  test('11. Сохранение результата', () async {
    var api = GameApi(mockApi(null, status: 204));
    await api.saveResult('42', 100, 25);
    checkRequest('POST', '/games/42/result');
    expect(jsonDecode(captured.body), {'score': 100, 'seconds': 25});
  });
}
