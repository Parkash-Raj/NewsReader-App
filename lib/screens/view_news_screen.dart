import 'package:flutter/material.dart';
import '../services/news_service.dart';
import '../models/news_model.dart';
import 'add_news_screen.dart';
import 'edit_news_screen.dart';

class ViewNewsScreen extends StatefulWidget {
  const ViewNewsScreen({super.key});

  @override
  State<ViewNewsScreen> createState() => _ViewNewsScreenState();
}

class _ViewNewsScreenState extends State<ViewNewsScreen> {
  final NewsService service = NewsService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text("📰 News Reader",
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () =>
            Navigator.push(context, MaterialPageRoute(builder: (_) => const AddNewsScreen()))
              .then((_) => setState(() {})),
        label: const Text("Add News"),
        icon: const Icon(Icons.add),
      ),

      body: ValueListenableBuilder(
        valueListenable: service.newsListenable,
        builder: (context, box, _) {
          final newsList = service.getAllNews();
          if (newsList.isEmpty) {
            return const Center(
              child: Text("No News Yet 🕊️",
                  style: TextStyle(fontSize: 20, color: Colors.grey)),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: newsList.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final news = newsList[index];

              return GestureDetector(
                onTap: () => Navigator.push(
                    context, MaterialPageRoute(builder: (_) => EditNewsScreen(news: news)))
                  .then((_) => setState(() {})),
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(news.title,
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        Text(news.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.black54)),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Chip(
                              label: Text(news.category),
                              backgroundColor: Colors.deepPurple.shade50,
                              labelStyle:
                                  const TextStyle(color: Colors.deepPurple),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
