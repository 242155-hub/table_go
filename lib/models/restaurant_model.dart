class Restaurant {
  final String id;
  final String name;
  final String image;
  final String category;
  final List<String> categories;
  final double rating;
  final String time;
  final double deliveryFee;
  final double minOrder;
  final int reviews;
  final bool featured;

  Restaurant({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    List<String>? categories,
    required this.rating,
    required this.time,
    required this.deliveryFee,
    required this.minOrder,
    required this.reviews,
    this.featured = false,
  }) : categories = categories ?? [category];
}