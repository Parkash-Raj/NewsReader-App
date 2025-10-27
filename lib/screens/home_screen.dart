import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/news_model.dart';
import '../widgets/news_tile.dart';
import 'add_news_screen.dart';
import 'view_news_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final newsBox = Hive.box<NewsModel>('newsBox');

    return Scaffold(
      appBar: AppBar(
        title: const Text("News Reader"),
      ),
      body: ValueListenableBuilder(
        valueListenable: newsBox.listenable(),
        builder: (context, Box<NewsModel> box, _) {
          if (box.values.isEmpty) {
            return const Center(child: Text("No News Added Yet"));
          }
          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context, index) {
              final news = box.getAt(index)!;
              return NewsTile(
                news: news,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ViewNewsScreen(news: news),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context,
            MaterialPageRoute(builder: (_) => const AddNewsScreen())
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
