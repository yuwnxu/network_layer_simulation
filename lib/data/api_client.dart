// Сетевой клиент
// Автор создания: 1
// Дата создания: 23-12-2026

import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

// HTTP-клиент для взаимодействия с сервером
class ApiClient {
  final String baseUrl; // Базовый адрем
  final http.Client _client; // HTTP клиент
  final _log = Logger(level: Level.debug); // Логирование
  String? _token; // Токен

  ApiClient(this.baseUrl, this._client);

  // Сохранение или удаление токена
  void setToken(String? token) {
    _token = token;
  }

  // Создание заголовка запроса
  Map<String, String> getHeaders() {
    var headers = {'Content-Type': 'application/json; charset=utf-8'};
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return headers;
  }

  // Создание адреса запроса
  Uri getUrl(String path) {
    return Uri.parse('$baseUrl$path');
  }

  // Проверка успешности ответа запроса
  void checkResponse(http.Response response, String path) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Ошибка сервера - ${response.statusCode}');
    }
    _log.d('[ApiClient]: Ошибка - ${response.statusCode} $path');
  }

  // Проверка сетевых ошибок
  void checkError(Object error) {
    _log.e('[ApiClient]: Ошибка - $error (${error.runtimeType})');
    if (error is http.ClientException) {
      throw Exception('Нет соединения с сервером');
    }
    if (error is TimeoutException) {
      throw Exception('Превышено время ожидания');
    }
  }

  // Отправка GET-запроса
  Future<http.Response> get(String path) async {
    _log.i('[ApiClient]: Запрос - GET $path');
    try {
      var url = getUrl(path);
      var response = await _client.get(url, headers: getHeaders());
      checkResponse(response, path);
      return response;
    } catch (error) {
      checkError(error);
      rethrow;
    }
  }

  // Отправка POST-запроса
  Future<http.Response> post(String path, Map<String, dynamic> body) async {
    _log.i('[ApiClient]: Запрос - POST $path');
    try {
      var url = getUrl(path);
      var response = await _client.post(url, headers: getHeaders(), body: jsonEncode(body));
      checkResponse(response, path);
      return response;
    } catch (error) {
      checkError(error);
      rethrow;
    }
  }

  // Отправка PUT-запроса
  Future<http.Response> put(String path, Map<String, dynamic> body) async {
    _log.i('[ApiClient]: Запрос - PUT $path');
    try {
      var url = getUrl(path);
      var response = await _client.put(url, headers: getHeaders(), body: jsonEncode(body));
      checkResponse(response, path);
      return response;
    } catch (error) {
      checkError(error);
      rethrow;
    }
  }

  // Закрытие сетевого клиента
  void close() {
    _client.close();
  }
}
