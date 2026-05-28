abstract class LocalStorageService {
  /// Инициализировать хранилище
  Future<void> initialize();

  /// Сохранить данные
  Future<void> save(String key, dynamic value);

  /// Получить данные
  Future<dynamic> get(String key);

  /// Получить все данные из коллекции
  Future<List<dynamic>> getAll(String collectionName);

  /// Обновить данные
  Future<void> update(String key, dynamic value);

  /// Удалить данные
  Future<void> delete(String key);

  /// Удалить всю коллекцию
  Future<void> deleteCollection(String collectionName);

  /// Очистить всё хранилище
  Future<void> clear();

  /// Проверить наличие ключа
  Future<bool> exists(String key);

  /// Получить количество элементов в коллекции
  Future<int> count(String collectionName);

  /// Поиск по условию
  Future<List<dynamic>> query(
    String collectionName,
    bool Function(dynamic) predicate,
  );
}
