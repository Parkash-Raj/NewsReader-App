import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../services/news_service.dart';

class EditNewsScreen extends StatelessWidget {
  final NewsModel news;
  const EditNewsScreen({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    final titleController = TextEditingController(text: news.title);
    final descController = TextEditingController(text: news.description);
    final categoryController = TextEditingController(text: news.category);
    final NewsService service = NewsService();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit News"),
        centerTitle: true,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: descController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: categoryController,
              decoration: const InputDecoration(
                labelText: "Category",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),

            // ✅ UPDATE BUTTON
            ElevatedButton(
              onPressed: () {
                news.title = titleController.text;
                news.description = descController.text;
                news.category = categoryController.text;
                service.updateNews(news);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text("Update"),
            ),

            const SizedBox(height: 12),

            // ✅ DELETE BUTTON
            OutlinedButton.icon(
              onPressed: () {
                service.deleteNews(news);
                Navigator.pop(context);
              },
              icon: const Icon(Icons.delete, color: Colors.red),
              label: const Text("Delete", style: TextStyle(color: Colors.red)),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                side: const BorderSide(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
