import 'package:flutter/material.dart';

import '../features/auth/presentation/pages/login_page.dart';
import '../features/auth/presentation/pages/register_page.dart';
import '../features/tasks/presentation/pages/task_list_page.dart';

class AppRoutes {
  static const login = "/login";
  static const register = "/register";
  static const tasks = "/tasks";

  static Map<String, WidgetBuilder> routes = {
    login: (_) => const LoginPage(),
    register: (_) => const RegisterPage(),
    tasks: (_) => const TaskListPage(),
  };
}
