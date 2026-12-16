import 'package:flutter/material.dart';
import 'package:hackfusion_app_client/hackfusion_app_client.dart';

final client = Client('https://lakshya-hackfusion.api.serverpod.space/');

void main() => runApp(const CalorieApp());

class CalorieApp extends StatelessWidget {
  const CalorieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calorie Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int goal = 2000;
  List<MealLog> meals = [];
  bool loading = true;
  String? error;

  int get total => meals.fold(0, (sum, m) => sum + m.calories);

  @override
  void initState() {
    super.initState();
    refresh();
  }

  Future<void> refresh() async {
    try {
      final g = await client.meal.getGoal();
      final m = await client.meal.getTodayMeals();
      setState(() {
        goal = g;
        meals = m;
        loading = false;
        error = null;
      });
    } catch (e) {
      setState(() {
        loading = false;
        error = e.toString();
      });
    }
  }

  Future<void> addMeal(String name, int cal, String type) async {
    try {
      await client.meal.addMeal(MealLog(
        name: name,
        calories: cal,
        mealType: type,
        createdAt: DateTime.now(),
      ));
      await refresh();
    } catch (e) {
      setState(() => error = e.toString());
    }
  }

  Future<void> deleteMeal(int id) async {
    try {
      await client.meal.deleteMeal(id);
      await refresh();
    } catch (e) {
      setState(() => error = e.toString());
    }
  }

  Future<void> saveGoal(int v) async {
    try {
      await client.meal.setGoal(v);
      await refresh();
    } catch (e) {
      setState(() => error = e.toString());
    }
  }

  Future<void> showAddDialog() async {
    final nameCtrl = TextEditingController();
    final calCtrl = TextEditingController();
    String type = 'Breakfast';
    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setD) => AlertDialog(
          title: const Text('Add meal'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Food name'),
              ),
              TextField(
                controller: calCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Calories'),
              ),
              const SizedBox(height: 12),
              DropdownButton<String>(
                value: type,
                isExpanded: true,
                items: ['Breakfast', 'Lunch', 'Dinner', 'Snack']
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (v) => setD(() => type = v!),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final cal = int.tryParse(calCtrl.text);
                if (nameCtrl.text.trim().isEmpty || cal == null) return;
                addMeal(nameCtrl.text.trim(), cal, type);
                Navigator.pop(ctx);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> showGoalDialog() async {
    final ctrl = TextEditingController(text: goal.toString());
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Daily goal'),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Calories per day'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final v = int.tryParse(ctrl.text);
              if (v != null && v > 0) saveGoal(v);
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = (total / goal).clamp(0.0, 1.0);
    final over = total > goal;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calorie Tracker'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: refresh),
          IconButton(icon: const Icon(Icons.flag), onPressed: showGoalDialog),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddDialog,
        child: const Icon(Icons.add),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                if (error != null)
                  Container(
                    width: double.infinity,
                    color: Colors.red.shade900,
                    padding: const EdgeInsets.all(8),
                    child: Text(error!,
                        style: const TextStyle(color: Colors.white)),
                  ),
                Card(
                  margin: const EdgeInsets.all(16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('$total / $goal kcal',
                            style: Theme.of(context).textTheme.headlineSmall),
                        const SizedBox(height: 12),
                        LinearProgressIndicator(
                          value: progress,
                          minHeight: 12,
                          color: over ? Colors.red : Colors.green,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        const SizedBox(height: 8),
                        Text(over
                            ? '${total - goal} kcal over goal'
                            : '${goal - total} kcal remaining'),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: meals.isEmpty
                      ? const Center(child: Text('No meals yet. Tap + to add.'))
                      : ListView.builder(
                          itemCount: meals.length,
                          itemBuilder: (ctx, i) {
                            final m = meals[i];
                            return ListTile(
                              leading: const Icon(Icons.restaurant),
                              title: Text(m.name),
                              subtitle: Text(m.mealType),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('${m.calories} kcal'),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline),
                                    onPressed: () => deleteMeal(m.id!),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
