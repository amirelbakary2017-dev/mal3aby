class Stadium {
  final String name;
  final String location;
  final int price;
  final String image;

  Stadium({
    required this.name,
    required this.location,
    required this.price,
    required this.image,
  });
}

final stadiums = [
  Stadium(
    name: "ملعب النجوم",
    location: "التجمع الخامس",
    price: 300,
    image: "assets/studem.png",
  ),
  Stadium(
    name: "ملعب الأبطال",
    location: "مدينة نصر",
    price: 250,
    image: "assets/studem.png",
  ),
  
];
