import 'package:flutter/material.dart';

import 'readme_sheet.dart';

class TaskScaffold extends StatelessWidget {
  const TaskScaffold({
    super.key,
    required this.title,
    required this.readmeAsset,
    required this.body,
    this.floatingActionButton,
  });

  final String title;
  final String readmeAsset;
  final Widget body;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
            tooltip: 'Описание задачи',
            icon: const Icon(Icons.menu_book_outlined),
            onPressed: () => showReadmeSheet(context, readmeAsset),
          ),
        ],
      ),
      body: SafeArea(child: body),
      floatingActionButton: floatingActionButton,
    );
  }
}
