import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:newas/data/models/article_model.dart';
import 'package:newas/data/services/history_service.dart';
import 'package:newas/presentation/home/views/news_details.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24.0, 20.0, 24.0, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Suas Notícias',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                        ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(1),
                    decoration: BoxDecoration(
                      color: colorScheme.onSurface.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.delete_sweep),
                      onPressed: () => HistoryService().clearHistory(),
                    ),
                  )
                ],
              ),
             Text(
                'Vistos recentemente',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: colorScheme.tertiary),
              ),
              const SizedBox(height: 16),
              
              Expanded(
                child: ValueListenableBuilder(
                  valueListenable: Hive.box<ArticleModel>('news_history_box').listenable(),
                  builder: (context, Box<ArticleModel> box, _) {
                    final history = box.values.toList().reversed.toList();
        
                    if (history.isEmpty) {
                      return Center(
                        child: Text('No history found. Start reading some news!',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: colorScheme.tertiary),),
                      );
                    }
        
                    return ListView.builder(
                      itemCount: history.length,
                      itemBuilder: (context, index) {
                        final article = history[index];
                        
                        return ListTile(
                          leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: article.image.isNotEmpty
                                  ? Image.network(
                                      article.image,
                                      width: 60,
                                      height: 60,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) => Container(
                                        width: 60,
                                        height: 60,
                                        color: Colors.grey[300],
                                        child: const Icon(Icons.broken_image, size: 20, color: Colors.grey),
                                      ),
                                    )
                                  : Container(
                                      width: 60,
                                      height: 60,
                                      color: Colors.grey[300],
                                      child: const Icon(Icons.image_not_supported, size: 20, color: Colors.grey),
                                    ),
                            ),
                          title: Text(
                            article.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: colorScheme.tertiary),
                          ),
                          subtitle: Text(article.sourceName, 
                          style: TextStyle(fontSize: 12, color: colorScheme.secondary),),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => NewsDetails(article: article),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}