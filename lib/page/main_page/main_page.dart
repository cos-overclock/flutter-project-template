import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_project_template/routes/router.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Main Page'),
        actions: [
          IconButton(
            onPressed: () => context.push(AppRoute.log.path),
            icon: Icon(Icons.file_open),
          ),
        ],
      ),
      body: const Center(child: Text('Hello World!')),
    );
  }
}
