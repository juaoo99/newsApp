import 'package:hive/hive.dart';

part 'article_model.g.dart';

@HiveType(typeId: 1) 
class ArticleModel extends HiveObject {
  @HiveField(0)
  final String title;
  
  @HiveField(1)
  final String description;
  
  @HiveField(2)
  final String content;
  
  @HiveField(3)
  final String url;
  
  @HiveField(4)
  final String image;
  
  @HiveField(5)
  final String publishedAt;
  
  @HiveField(6)
  final String sourceName;

  ArticleModel({
    required this.title,
    required this.description,
    required this.url,
    required this.image,
    required this.publishedAt,
    required this.sourceName,
    required this.content,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      url: json['url'] ?? '',
      image: json['image'] ?? '',
      publishedAt: json['publishedAt'] ?? '',
      sourceName: json['source']?['name'] ?? '',
      content: json['content'] ?? '',
    );
  }
}