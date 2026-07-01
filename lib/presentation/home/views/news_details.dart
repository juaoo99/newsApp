import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../data/models/article_model.dart';
import '../../../../data/services/history_service.dart';

class NewsDetails extends StatefulWidget {
  final ArticleModel article;

  const NewsDetails({super.key, required this.article});

  @override
  State<NewsDetails> createState() => _NewsDetailsState();

}

class _NewsDetailsState extends State<NewsDetails> {
  ArticleModel get article => widget.article;

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      await HistoryService().addToHistory(article);
    });
  }

  String _obterUrlImagemValida(String url) {
    if (url.isEmpty || url.contains('dn-black') || url.endsWith('.svg')) {
      return 'https://images.unsplash.com/photo-1504711434969-e33886168f5c?q=80&w=800';
    }
    return url;
  }

  Future<void> _abrirArtigoOriginal(BuildContext context) async {
    final Uri url = Uri.parse(article.url);
    if (url.toString().isNotEmpty) {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Não foi possível abrir o link desta notícia.')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        elevation: 4,
        backgroundColor: colorScheme.inversePrimary,
        child: const Icon(Icons.share, color: Colors.white),
        onPressed: () async {
          if (article.url.isNotEmpty) {
            await Share.share(
              'Confira esta notícia: ${article.title}\n\nLeia mais em: ${article.url}',
              subject: article.title,
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Link indisponível para compartilhamento.')),
            );
          }
        },
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: MediaQuery.of(context).size.height * 0.4,
            pinned: true,
            elevation: 0,
            backgroundColor: colorScheme.surface,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipOval(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    color: Colors.black.withValues(alpha: 0.3),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    _obterUrlImagemValida(article.image),
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: Colors.transparent,
                      child: const Icon(Icons.image_not_supported, size: 50),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.4),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.6),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 20,
                    child: Text(
                      article.title,
                      style: TextStyle(
                        color: colorScheme.surface,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: colorScheme.inversePrimary.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          article.sourceName.isNotEmpty ? article.sourceName : 'Global News',
                          style: TextStyle(
                            color: colorScheme.surface,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        article.publishedAt.length > 10 
                            ? article.publishedAt.substring(0, 10) 
                            : article.publishedAt,
                        style: TextStyle(color: Colors.grey[500], fontSize: 13),
                      ),
                    ],
                  ),                
                  const SizedBox(height: 16),                  
                  Text(
                    article.content.isNotEmpty 
                        ? article.content 
                        : article.description,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.6,
                      color: colorScheme.secondary,
                    ),
                  ),
                  const SizedBox(height: 40),
                  
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.tertiary,
                        foregroundColor: colorScheme.onPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 2,
                      ),
                      onPressed: () => _abrirArtigoOriginal(context),
                      icon: const Icon(Icons.launch, size: 20),
                      label: const Text(
                        'Read Full Article',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}