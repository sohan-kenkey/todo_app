import 'package:flutter/material.dart';
import '../models/todo.dart';
import 'todo_list_screen.dart';
import 'pending_todos_screen.dart';
import 'completed_todos_screen.dart';
import 'settings_screen.dart';
import 'about_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final List<Todo> todosList = [];
  final _todoController = TextEditingController();

  void _handleToDoChange(Todo todo) {
    setState(() {
      todo.isCompleted = !todo.isCompleted;
    });
  }

  void _deleteToDoItem(String id) {
    setState(() {
      todosList.removeWhere((item) => item.id == id);
    });
  }

  void _addToDoItem(String toDo) {
    if (toDo.isEmpty) return;
    setState(() {
      todosList.add(
        Todo(id: DateTime.now().millisecondsSinceEpoch.toString(), title: toDo),
      );
    });
    _todoController.clear();
  }

  void _editToDoItem(Todo todo) {
    _todoController.text = todo.title;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Todo'),
          content: TextField(
            controller: _todoController,
            decoration: const InputDecoration(hintText: 'Edit your task'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _todoController.clear();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  todo.title = _todoController.text;
                });
                _todoController.clear();
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _navigateToTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  List<Widget> _getScreens() {
    return [
      TodoListScreen(
        todos: todosList,
        todoController: _todoController,
        onAddTodo: _addToDoItem,
        onToDoChanged: _handleToDoChange,
        onDeleteItem: _deleteToDoItem,
        onEditItem: _editToDoItem,
        onNavigate: _navigateToTab,
      ),
      PendingTodosScreen(
        todos: todosList,
        onToDoChanged: _handleToDoChange,
        onDeleteItem: _deleteToDoItem,
        onEditItem: _editToDoItem,
        onNavigate: _navigateToTab,
      ),
      CompletedTodosScreen(
        todos: todosList,
        onToDoChanged: _handleToDoChange,
        onDeleteItem: _deleteToDoItem,
        onEditItem: _editToDoItem,
        onNavigate: _navigateToTab,
      ),
      SettingsScreen(onNavigate: _navigateToTab),
      AboutScreen(onNavigate: _navigateToTab),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getScreens()[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'All'),
          BottomNavigationBarItem(
            icon: Icon(Icons.pending_actions),
            label: 'Pending',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_circle),
            label: 'Completed',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'About'),
        ],
      ),
    );
  }
}
