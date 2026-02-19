import 'package:dsw56002/models/task_model.dart';
import 'package:dsw56002/pages/login.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<TaskModel> _tasks = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadTasks());
  }

  void _loadTasks() {
    setState(() {
      _tasks = [
        TaskModel(id: 6, title: 'Sample task', description: 'Sample description', modifiedAt: '2026-01-11T14:00:00'),
        TaskModel(id: 6, title: 'Sample task', description: 'Sample description', modifiedAt: '2026-01-11T14:00:00'),
        TaskModel(id: 6, title: 'Sample task', description: 'Sample description', modifiedAt: '2026-01-11T14:00:00'),
        TaskModel(id: 6, title: 'Sample task', description: 'Sample description', modifiedAt: '2026-01-11T14:00:00'),
        TaskModel(id: 6, title: 'Sample task', description: 'Sample description', modifiedAt: '2026-01-11T14:00:00'),
        TaskModel(id: 6, title: 'Sample task', description: 'Sample description', modifiedAt: '2026-01-11T14:00:00'),
        TaskModel(id: 6, title: 'Sample task', description: 'Sample description', modifiedAt: '2026-01-11T14:00:00'),
        TaskModel(id: 6, title: 'Sample task', description: 'Sample description', modifiedAt: '2026-01-11T14:00:00'),
        TaskModel(id: 6, title: 'Sample task', description: 'Sample description', modifiedAt: '2026-01-11T14:00:00'),
        TaskModel(id: 6, title: 'Sample task', description: 'Sample description', modifiedAt: '2026-01-11T14:00:00'),
        TaskModel(id: 6, title: 'Sample task', description: 'Sample description', modifiedAt: '2026-01-11T14:00:00'),
        TaskModel(id: 6, title: 'Sample task', description: 'Sample description', modifiedAt: '2026-01-11T14:00:00'),
        TaskModel(id: 6, title: 'Sample task', description: 'Sample description', modifiedAt: '2026-01-11T14:00:00'),
        TaskModel(id: 6, title: 'Sample task', description: 'Sample description', modifiedAt: '2026-01-11T14:00:00'),
        TaskModel(id: 6, title: 'Sample task', description: 'Sample description', modifiedAt: '2026-01-11T14:00:00'),
      ];
    });
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);

    await Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(builder: (_) => const LoginView()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          )
        ],
      ),
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (_, index) {
          final task = _tasks[index];
          final dateText = task.modifiedAt != null ? DateTime.parse(task.modifiedAt!).toLocal().toString().split('.').first : '';
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text(task.title),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),
                  Text(task.description),
                  if (dateText.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(dateText, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ),
                ],
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}
