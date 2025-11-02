
import '../models/todo.dart';

class TodoProvider {
  // Dummy method that just returns some fake data
  Future<List<Todo>> getAllTodos() async {
    await Future.delayed(const Duration(milliseconds: 500)); // simulate delay

    // Replace this with any static data you want
    final todos = <Todo>[
      Todo(id: '1', title: 'Learn Flutter', done: false),
      Todo(id: '2', title: 'Buy groceries', done: true),
      Todo(id: '3', title: 'Take a break', done: false),
    ];

    return todos;
  }
}
