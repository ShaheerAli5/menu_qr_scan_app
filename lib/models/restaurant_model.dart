class Restaurant {
  final String id;
  final String name;
  final String logo;
  final String category;
  final String address;
  final double rating;

  Restaurant({
    required this.id,
    required this.name,
    required this.logo,
    required this.category,
    required this.address,
    required this.rating,
  });

  factory Restaurant.fromFirestore(Map<String, dynamic> data, String id) {
    return Restaurant(
      id: id,
      name: data['name'] ?? '',
      logo: data['logo'] ?? '',
      category: data['category'] ?? 'Fast Food',
      address: data['address'] ?? '',
      rating: (data['rating'] ?? 0.0).toDouble(),
    );
  }
}
