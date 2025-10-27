import 'package:hive_flutter/hive_flutter.dart';
import 'models/news_model.dart';

class HiveInit {
  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(NewsModelAdapter());
    await Hive.openBox<NewsModel>("newsBox");
  }
}
