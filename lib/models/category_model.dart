class CategoryModel {
  String id;
  String name;
  String imageName;

  CategoryModel({
    required this.id,
    required this.name,
    required this.imageName,
  });

  static List<CategoryModel> categories = [
    CategoryModel(id: 'id', name: 'General', imageName: 'general'),
    CategoryModel(id: 'id', name: 'Business', imageName: 'business'),
    CategoryModel(id: 'id', name: 'Entertainment', imageName: 'entertainment'),
    CategoryModel(id: 'id', name: 'Health', imageName: 'health'),
    CategoryModel(id: 'id', name: 'Science', imageName: 'science'),
    CategoryModel(id: 'id', name: 'Technology', imageName: 'technology'),
    CategoryModel(id: 'id', name: 'Sport', imageName: 'sport'),
  ];
}
