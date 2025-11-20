import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../widgets/todo_item.dart';
import '../widgets/app_drawer.dart';
import '../widgets/custom_app_bar.dart';

class TodoListScreen extends StatelessWidget {
  final List<Todo> todos;
  final TextEditingController todoController;
  final Function(String) onAddTodo;
  final Function(Todo) onToDoChanged;
  final Function(String) onDeleteItem;
  final Function(Todo) onEditItem;
  final Function(int)? onNavigate;

  const TodoListScreen({
    super.key,
    required this.todos,
    required this.todoController,
    required this.onAddTodo,
    required this.onToDoChanged,
    required this.onDeleteItem,
    required this.onEditItem,
    this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEEFF5),
      appBar: const CustomAppBar(),
      drawer: AppDrawer(onNavigate: onNavigate),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          children: [
            // Add Todo Input at Top
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(right: 10, top: 10),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.grey,
                          offset: Offset(0.0, 0.0),
                          blurRadius: 10.0,
                          spreadRadius: 0.0,
                        ),
                      ],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      controller: todoController,
                      decoration: const InputDecoration(
                        hintText: 'Add a new todo item',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 10),
                  child: ElevatedButton(
                    onPressed: () {
                      onAddTodo(todoController.text);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: const Size(60, 60),
                      elevation: 10,
                    ),
                    child: const Text(
                      '+',
                      style: TextStyle(fontSize: 40, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Todo List
            Expanded(
              child: ListView(
                children: [
                  Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    child: const Text(
                      'All ToDos',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  for (Todo todo in todos)
                    TodoItem(
                      todo: todo,
                      onToDoChanged: onToDoChanged,
                      onDeleteItem: onDeleteItem,
                      onEditItem: onEditItem,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
