import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:newas/data/models/article_model.dart';
import 'package:newas/data/services/news_api_service.dart';
import 'package:newas/presentation/home/views/news_details.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _categories = ['General', 'Technology', 'Politics', 'Science', 'Health', 'Art', 'Food', 'Sports'];
  String _selectedCategory = 'General';
  bool _isLoading = false;
  List<ArticleModel> _searchResults = [];
  
  String _currentCountry = 'br';

  final Map<String, String> _countries = {
    'Brazil': 'br','Canada': 'ca', 'China': 'cn', 'Colombia': 'co','France': 'fr', 'Germany': 'de', 'Greece': 'gr', 'Hong Kong': 'hk',
    'India': 'in', 'Indonesia': 'id', 'Italy': 'it', 'Japan': 'jp', 'Malaysia': 'my', 'Mexico': 'mx',    'Netherlands': 'nl', 'Norway': 'no','Philippines': 'ph', 'Portugal': 'pt',  'Russia': 'ru', 'Singapore': 'sg', 'Spain': 'es', 'Switzerland': 'ch','Taiwan': 'tw', 'Ukraine': 'ua', 'United Kingdom': 'gb',
    'United States': 'us'
  };

  @override
  void initState() {
    super.initState();
    _fetchCategoryNews();
  }

  Future<void> _fetchCategoryNews({String? query}) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final news = await NewsApiService().fetchTopHeadlines(
        category: _selectedCategory.toLowerCase(),
        query: query ?? _searchController.text.trim(),
        country: _currentCountry,
      );
      
      if (!mounted) return;
      
      setState(() {
        _searchResults = news;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error loading news: $e', style: const TextStyle(color: Colors.white)),
          backgroundColor: Theme.of(context).colorScheme.error,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.only(
            bottom: MediaQuery.of(context).size.height - 250,
            left: 16,
            right: 16,
          ),
          duration: const Duration(seconds: 4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    } finally {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });
    }
  }

  void _showLocationPicker() {
    final colorScheme = Theme.of(context).colorScheme;

    showModalBottomSheet(
      context: context,
      backgroundColor: colorScheme.inversePrimary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Select Location',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.surface,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: _countries.length,
                  itemBuilder: (context, index) {
                    final countryName = _countries.keys.elementAt(index);
                    final countryCode = _countries.values.elementAt(index);
                    final isSelected = _currentCountry == countryCode;

                    return ListTile(
                      title: Text(
                        textAlign: TextAlign.center,
                        countryName,
                        style: TextStyle(
                          color: isSelected ? colorScheme.surface : colorScheme.secondary,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      trailing: isSelected 
                          ? Icon(CupertinoIcons.check_mark, color: colorScheme.primary, size: 20) 
                          : null,
                      onTap: () {
                        Navigator.pop(context);
                        if (!isSelected) {
                          setState(() {
                            _currentCountry = countryCode;
                          });
                          _fetchCategoryNews();
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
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
                    'Discover',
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
                      icon: Icon(
                        _currentCountry == 'br' ? CupertinoIcons.location : CupertinoIcons.location_fill, 
                        color: _currentCountry == 'br' ? colorScheme.onSurface : colorScheme.primary, 
                        size: 20
                      ),
                      onPressed: _showLocationPicker, 
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Noticias e artigos de todo o mundo',
                style: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: colorScheme.onSurface.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Icon(CupertinoIcons.search, color: Colors.grey[400], size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              onSubmitted: (value) {
                                if (value.trim().isNotEmpty) {
                                  _fetchCategoryNews(query: value.trim());
                                }
                              },
                              decoration: InputDecoration(
                                hintText: 'Search',
                                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 16),
                                border: InputBorder.none,
                                isDense: true,
                              ),
                              style: TextStyle(color: colorScheme.onSurface),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              SizedBox(
                height: 38,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    final isSelected = category == _selectedCategory;
                    return Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedCategory = category;
                            _searchController.clear();
                          });
                          _fetchCategoryNews();
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              category,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                color: isSelected ? colorScheme.tertiary : colorScheme.primary,
                              ),
                            ),
                            if (isSelected)
                              Container(
                                margin: const EdgeInsets.only(top: 4),
                                height: 2,
                                decoration: BoxDecoration(
                                  color: colorScheme.primary,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),

              Expanded(
                child: _isLoading
                    ? const Center(child: CupertinoActivityIndicator())
                    : _searchResults.isEmpty
                        ? Center(child: 
                        Text('No articles found.',
                        style: TextStyle(fontSize: 16, color: colorScheme.tertiary)))
                        : ListView.builder(
                            itemCount: _searchResults.length,
                            padding: const EdgeInsets.only(bottom: 100), 
                            itemBuilder: (context, index) {
                              final article = _searchResults[index];
                              
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => NewsDetails(article: article),
                                    ),
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: article.image.isNotEmpty
                                            ? Image.network(
                                                article.image,
                                                width: 80,
                                                height: 80,
                                                fit: BoxFit.cover,
                                                errorBuilder: (c, e, s) => Container(
                                                  width: 80,
                                                  height: 80,
                                                  color: Colors.grey[300],
                                                  child: const Icon(Icons.broken_image, size: 20),
                                                ),
                                              )
                                            : Container(
                                                width: 80,
                                                height: 80,
                                                color: Colors.grey[300],
                                                child: const Icon(Icons.image_not_supported, size: 20),
                                              ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              article.title,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                                color: colorScheme.onSurface,
                                                height: 1.2,
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Row(
                                              children: [
                                                Icon(CupertinoIcons.clock, size: 12, color: Colors.grey[500]),
                                                const SizedBox(width: 4),
                                                Expanded(
                                                  child: Text(
                                                    article.publishedAt,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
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