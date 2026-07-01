import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/article_model.dart';

class HistoryService {
  static const String _boxName = 'news_history_box';

  static Future<void> init() async {
    if (!Hive.isAdapterRegistered(1)) { 
      Hive.registerAdapter(ArticleModelAdapter());
    }
    await Hive.openBox<ArticleModel>(_boxName);
  }

  Future<void> addToHistory(ArticleModel article) async {
    final box = Hive.box<ArticleModel>(_boxName);
    final List<ArticleModel> currentHistory = box.values.toList();

    // evita duplicados: Se a notícia já existe pelo link/url, remove a antiga
    // para que a nova fique no topo da lista (como notícia mais recente)
    final int existingIndex = currentHistory.indexWhere((item) => item.url == article.url);
    if (existingIndex != -1) {
      await box.deleteAt(existingIndex);
    }

    await box.add(article);

    if (box.length > 50) {
      await box.deleteAt(0); 
    }
  }

  List<ArticleModel> getHistory() {
    final box = Hive.box<ArticleModel>(_boxName);
    return box.values.toList().reversed.toList();
  }

  // Limpa todo o histórico (útil para colocar um botão no Profile)
  Future<void> clearHistory() async {
    final box = Hive.box<ArticleModel>(_boxName);
    await box.clear();
  }
}