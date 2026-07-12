import '../datasource/home_local_datasource.dart';

class HomeRepository {
  final HomeLocalDataSource _localDataSource;

  HomeRepository(this._localDataSource);

  String? getUserName() => _localDataSource.getUserName();

  Future<void> saveUserName(String name) => _localDataSource.saveUserName(name);

  Future<void> clearUserName() => _localDataSource.clearUserName();
}
