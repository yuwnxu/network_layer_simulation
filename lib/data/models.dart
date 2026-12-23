// Модели приходиящие из сервера
// Автор создания: 1
// Дата создания: 23-12-2026

// Модель пользователя
// Автор создания: 1
// Дата создания: 23-12-2026
class UserDto {
  final String id; // Идентификатор
  final String name; // Имя
  final String email; // Почта

  UserDto(this.id, this.name, this.email);

  // Преобразование JSON в модель
  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(json['id'] as String, json['name'] as String, json['email'] as String);
  }
}

// Модель авторизации
// Автор создания: 1
// Дата создания: 23-12-2026
class AuthResultDto {
  final String token; // Токен
  final UserDto user; // Пользователь

  AuthResultDto(this.token, this.user);

  // Преобразование JSON в модель
  factory AuthResultDto.fromJson(Map<String, dynamic> json) {
    return AuthResultDto(json['token'] as String, UserDto.fromJson(json['user'] as Map<String, dynamic>));
  }
}

// Модель игры
// Автор создания: 1
// Дата создания: 23-12-2026
class GameDto {
  final String id; // Идентификатор
  final String title; // Заголовок
  final String category; // Категория
  final String startAt; // Дата

  GameDto(this.id, this.title, this.category, this.startAt);

  // Преобразование JSON в модель
  factory GameDto.fromJson(Map<String, dynamic> json) {
    return GameDto(json['id'] as String, json['title'] as String, json['category'] as String, json['startAt'] as String);
  }
}

// Модель статистики
// Автор создания: 1
// Дата создания: 23-12-2026
class StatsDto {
  final int earnings; // Достижения
  final int imageWins; // Количесто побед в игре image
  final int circleWins; // Количесто побед в игре circle
  final int scheduledGames; // Количество пройденный игр

  StatsDto(this.earnings, this.imageWins, this.circleWins, this.scheduledGames);

  // Преобразование JSON в модель
  factory StatsDto.fromJson(Map<String, dynamic> json) {
    return StatsDto(json['earnings'] as int, json['imageWins'] as int, json['circleWins'] as int, json['scheduledGames'] as int);
  }
}
