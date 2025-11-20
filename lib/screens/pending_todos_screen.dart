import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../widgets/todo_item.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/app_drawer.dart';

class PendingTodosScreen extends StatelessWidget {
  final List<Todo> todos;
  final Function(Todo) onToDoChanged;
  final Function(String) onDeleteItem;
  final Function(Todo) onEditItem;
  final Function(int)? onNavigate;

  const PendingTodosScreen({
    super.key,
    required this.todos,
    required this.onToDoChanged,
    required this.onDeleteItem,
    required this.onEditItem,
    this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    // Filter only pending (incomplete) todos
    final pendingTodos = todos.where((todo) => !todo.isCompleted).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFEEEFF5),
      appBar: const CustomAppBar(),
      drawer: AppDrawer(onNavigate: onNavigate),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.pending_actions,
                    color: Colors.orange,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 15),
                const Text(
                  'Pending Tasks',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${pendingTodos.length} tasks remaining',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.orange.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: pendingTodos.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            size: 80,
                            color: Colors.grey.shade300,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'No pending tasks!',
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.grey.shade500,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'All caught up! 🎉',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade400,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: pendingTodos.length,
                      itemBuilder: (context, index) {
                        return TodoItem(
                          todo: pendingTodos[index],
                          onToDoChanged: onToDoChanged,
                          onDeleteItem: onDeleteItem,
                          onEditItem: onEditItem,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
