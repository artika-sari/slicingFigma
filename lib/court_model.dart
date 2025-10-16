class Court {
  // Mengubah ke konvensi lowerCamelCase (misalnya ItemName menjadi itemName)
  final String itemName;
  final String hall;
  final String price;
  final double rating;
  final String imagePath;
  bool isLiked; // Mengubah IsLiked menjadi isLiked

  Court({
    required this.itemName,
    required this.hall,
    required this.price,
    required this.rating,
    required this.imagePath,
    this.isLiked = false,
  });
}