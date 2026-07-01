import 'package:flutter/material.dart';
import '../../../../data/models/article_model.dart';
import 'news_card_horizontal.dart';

class BreakingNewsSection extends StatelessWidget {
  final List<ArticleModel> articles;

  const BreakingNewsSection({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
           Text(
              'Notícias em Destaque',
              style: TextStyle(
                color: colorScheme.inversePrimary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 250,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: articles.length,
            itemBuilder: (context, index) {
              final article = articles[index];
              return NewsCardHorizontal(article: article);
            },
          ),
        ),
      ],
    );
  }
}