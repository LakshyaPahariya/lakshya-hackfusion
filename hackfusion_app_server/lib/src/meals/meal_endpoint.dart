import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class MealEndpoint extends Endpoint {
  Future<MealLog> addMeal(Session session, MealLog meal) async {
    meal.createdAt = DateTime.now();
    return await MealLog.db.insertRow(session, meal);
  }

  Future<List<MealLog>> getTodayMeals(Session session) async {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    return await MealLog.db.find(
      session,
      where: (t) => t.createdAt >= start,
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  Future<void> deleteMeal(Session session, int id) async {
    await MealLog.db.deleteWhere(session, where: (t) => t.id.equals(id));
  }

  Future<int> getGoal(Session session) async {
    final goal = await CalorieGoal.db.findFirstRow(session);
    return goal?.dailyGoal ?? 2000;
  }

  Future<void> setGoal(Session session, int value) async {
    final goal = await CalorieGoal.db.findFirstRow(session);
    if (goal == null) {
      await CalorieGoal.db.insertRow(session, CalorieGoal(dailyGoal: value));
    } else {
      goal.dailyGoal = value;
      await CalorieGoal.db.updateRow(session, goal);
    }
  }
}
