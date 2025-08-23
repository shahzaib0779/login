class Indoor {
  final String name;
  final String location;
  final String phone;
  final String price;
  final String description;
  final List<String> images;
  final String poster_image;

  Indoor({
    required this.name,
    required this.location,
    required this.phone,
    required this.price,
    required this.description,
    required this.images,
    required this.poster_image,
  });

  factory Indoor.fromJson(Map<String, dynamic> json) {
    return Indoor(
      name: json['name'] as String,
      location: json['location'] as String,
      phone: json['phone'] as String,
      price: json['price'] as String,
      description: json['description'] as String,
      poster_image: json['poster_image'] as String,
      images: List<String>.from(json['images'] as List),
    );
  }
}