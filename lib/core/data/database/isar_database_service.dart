import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../../../modules/gym/features/workout/data/model/workout_schema.dart';

class IsarDatabaseService {
  Isar? _isar;

  Isar get instance {
    final database = _isar;
    if (database == null) {
      throw StateError('Isar has not been initialized yet.');
    }
    return database;
  }

  Future<void> initialize() async {
    if (_isar != null) return;
    final directory = await getApplicationDocumentsDirectory();
    _isar = await Isar.open(
      [
        ExerciseDefinitionSchema,
        RoutineTemplateSchema,
        ActiveWorkoutDraftSchema,
        WorkoutSessionLogSchema,
      ],
      directory: directory.path,
      inspector: true,
    );
  }

  Future<void> clearAll() async {
    await instance.writeTxn(() => instance.clear());
  }
}
