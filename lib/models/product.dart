class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final double rating;
  final int ratingCount;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
    required this.ratingCount,
  });

  factory Product.fromJson(Map<String, dynamic> json){
    final rating = json['rating'] ?? {};
    return Product(
      id: json['id'],
      title: json['title'] ?? '',
      price: (json['price'] is int) ? (json['price'] as int).toDouble() : (json['price'] as num).toDouble(),
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      image: json['image'] ?? '',
      rating: (rating['rate'] ?? 0).toDouble(),
      ratingCount: (rating['count'] ?? 0) as int,
    );
  }

  Map<String,dynamic> toJson(){
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'category': category,
      'image': image,
      'rating': {'rate': rating, 'count': ratingCount},
    };
  }
}
