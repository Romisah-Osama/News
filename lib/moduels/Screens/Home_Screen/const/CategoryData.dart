 class CategoryData{
  final String id;
  final String title;
  final String image;
  CategoryData( {required this.id,required this.title,required this.image,});

  static List<CategoryData> categories = [
    CategoryData(id: 'general', title: 'General', image: 'assets/images/General.png'),
    CategoryData(id: 'business', title: 'Business', image: 'assets/images/Business.png'),
    CategoryData(id: 'sports', title: 'Sports', image: 'assets/images/Sports.png'),
    CategoryData(id: 'technology', title: 'Technology', image: 'assets/images/Technology.png'),
    CategoryData(id: 'health', title: 'Health', image: 'assets/images/Health.png'),
    CategoryData(id: 'science', title: 'Science', image: 'assets/images/Science.png'),
    CategoryData(id: 'entertainment', title: 'Entertainment', image: 'assets/images/Entertainment.png'),

  ];
}
