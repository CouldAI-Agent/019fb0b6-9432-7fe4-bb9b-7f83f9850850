enum ResourceType { journal, ebook }

class Resource {
  final String title;
  final String author;
  final String year;
  final String description;
  final ResourceType type;
  final String link;

  Resource({
    required this.title,
    required this.author,
    required this.year,
    required this.description,
    required this.type,
    required this.link,
  });
}
