import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;

import '../models/task_model.dart';
import 'task_remote_datasource.dart';

class TaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  final String baseUrl = "https://todo-bloc-app-760ed-default-rtdb.firebaseio.com";

  @override
  Future<List<TaskModel>> getTasks() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final url = "$baseUrl/tasks/$uid.json";

    final response = await http.get(Uri.parse(url));

    if (response.body == "null") {
      return [];
    }

    final Map<String, dynamic> data = json.decode(response.body);

    List<TaskModel> tasks = [];

    data.forEach((id, taskData) {
      if (taskData is Map<String, dynamic>) {
        tasks.add(
          TaskModel(
            id: id,
            title: taskData["title"] ?? "",
            completed: taskData["completed"] ?? false,
          ),
        );
      }
    });

    return tasks;
  }

  @override
  Future<void> addTask(String title) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final url = "$baseUrl/tasks/$uid.json";

    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: json.encode({"title": title, "completed": false}),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to add task");
    }
  }

  @override
  Future<void> deleteTask(String id) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final url = "$baseUrl/tasks/$uid/$id.json";

    await http.delete(Uri.parse(url));
  }

  @override
  Future<void> updateTask(String id, String title) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final url = "$baseUrl/tasks/$uid/$id.json";

    await http.patch(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: json.encode({"title": title}),
    );
  }

  @override
  Future<void> toggleTask(String id, bool completed) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final url = "$baseUrl/tasks/$uid/$id.json";

    await http.patch(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: json.encode({"completed": completed}),
    );
  }
}
