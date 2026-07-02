class WordPressPost {
  final String title;
  final String excerpt;
  final String link;
  final String featuredImageUrl;

  WordPressPost({
    required this.title,
    required this.excerpt,
    required this.link,
    required this.featuredImageUrl,
  });

  factory WordPressPost.fromJson(Map<String, dynamic> json) {
    String img = 'https://images.unsplash.com/photo-1531297484001-80022131f5a1?w=500';
    try {
      if (json['_embedded']?['wp:featuredmedia'] != null) {
        img = json['_embedded']['wp:featuredmedia'][0]['source_url'] ?? img;
      }
    } catch (_) {}

    return WordPressPost(
      title: json['title']?['rendered'] ?? 'Sin Título',
      excerpt: json['excerpt']?['rendered']?.replaceAll(RegExp(r'<[^>]*>'), '') ?? '',
      link: json['link'] ?? '',
      featuredImageUrl: img,
    );
  }
}