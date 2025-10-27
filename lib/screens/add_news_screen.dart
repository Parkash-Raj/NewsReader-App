import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../services/news_service.dart';

class AddNewsScreen extends StatefulWidget {
  const AddNewsScreen({super.key});

  @override
  State<AddNewsScreen> createState() => _AddNewsScreenState();
}

class _AddNewsScreenState extends State<AddNewsScreen> {
  final titleController = TextEditingController();
  final descController = TextEditingController();
  final categoryController = TextEditingController();

  final NewsService service = NewsService();

  void saveNews() {
    final news = NewsModel(
      title: titleController.text,
      description: descController.text,
      category: categoryController.text,
    );

    service.addNews(news);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add News")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: "Title")),
            TextField(controller: descController, maxLines: 4, decoration: const InputDecoration(labelText: "Description")),
            TextField(controller: categoryController, decoration: const InputDecoration(labelText: "Category")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: saveNews, child: const Text("Save")),
          ],
        ),
      ),
    );
  }
}
