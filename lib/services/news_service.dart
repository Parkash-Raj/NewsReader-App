import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/news_model.dart';

class NewsService {
  static const String boxName = "newsBox";

  Box<NewsModel> get box => Hive.box<NewsModel>(boxName);

  ValueListenable<Box<NewsModel>> get newsListenable => box.listenable();

  List<NewsModel> getAllNews() => box.values.toList();

  void addNews(NewsModel news) => box.add(news);

  void updateNews(NewsModel news) => news.save();

  void deleteNews(NewsModel news) => news.delete();
}
