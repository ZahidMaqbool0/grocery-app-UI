import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:grocearia_app/models/category_model.dart';
import 'package:grocearia_app/models/product_model.dart';
import 'package:grocearia_app/resources/app_images.dart';

class HomeProvider extends ChangeNotifier {
  // Category
  List<CategoryModel> _categoryData = _category;

  List<CategoryModel> get getCategoryData => _categoryData;

  //Products
  List<ProductModel> _productsData = _products;

  List<ProductModel> get productsData => _productsData;

  // Filter Products
  List<ProductModel> _filterProducts = [];

  List<ProductModel> get getFilterProducts => _filterProducts;

  void filterProducts(int id) {
    _filterProducts = _productsData.where((item) {
      return item.categoryId == id;
    }).toList();
    notifyListeners();
  }

  CategoryModel? _categoryName;

  CategoryModel? get getCategoryName => _categoryName;

  void getCategoriesNameData(int id) {
    _categoryName = _categoryData.firstWhere((item) => item.id == id);

    notifyListeners();
  }

  // Feature
  List<String> feture = _features;

  List<String> get getFeatures => _features;

  // Favorite
  final List<ProductModel> _favoriteItems = [];

  List<ProductModel> get favoriteItems => _favoriteItems;

  bool isFavorite(ProductModel product) {
    return _favoriteItems.any((item) => item.id == product.id);
  }

  void toggleFavorite(ProductModel product) {
    if (isFavorite(product)) {
      _favoriteItems.removeWhere((item) => item.id == product.id);
    } else {
      _favoriteItems.add(product);
    }
    notifyListeners();
  }
} // End ClaSS

List<CategoryModel> _category = [
  CategoryModel(id: 1, iamgePath: 'assets/images/fruits.jpeg', name: 'Fruits'),
  CategoryModel(id: 2, iamgePath: 'assets/images/meats.jpeg', name: 'Meats'),
  CategoryModel(
    id: 3,
    iamgePath: 'assets/images/seafood.jpeg',
    name: 'Seefood',
  ),
  CategoryModel(
    id: 4,
    iamgePath: 'assets/images/veggies.jpeg',
    name: 'Veggies',
  ),
  CategoryModel(id: 5, iamgePath: 'assets/images/dairy.jpeg', name: 'Dairy'),
  CategoryModel(id: 6, iamgePath: 'assets/images/bakery.jpeg', name: 'Bakery'),
  CategoryModel(
    id: 7,
    iamgePath: 'assets/images/beverages.jpeg',
    name: 'Beverages',
  ),
  CategoryModel(id: 8, iamgePath: 'assets/images/pantry.jpeg', name: 'Pantry'),
  CategoryModel(id: 9, iamgePath: 'assets/images/snacks.jpeg', name: 'Snacks'),
];

List<ProductModel> _products = [
  // Fruits (categoryId: 1)
  ProductModel(
    id: 1,
    name: "Fresh Apple",
    description: "Sweet red apples",
    imagePath: AppImages.image1,
    price: 200,
    discountPrice: 180,
    categoryId: 1,
    isAvailable: true,
    stockQuantity: 50,
    rating: 4.5,
    reviewCount: 20,
    isFeatured: true,
    isFavorite: false,
    unit: "kg",
    weight: "1kg",
  ),
  ProductModel(
    id: 2,
    name: "Banana",
    description: "Healthy bananas",
    imagePath: AppImages.image2,
    price: 120,
    discountPrice: 100,
    categoryId: 1,
    isAvailable: true,
    stockQuantity: 60,
    rating: 4.2,
    reviewCount: 15,
    isFeatured: false,
    isFavorite: false,
    unit: "dozen",
    weight: "1 dozen",
  ),
  ProductModel(
    id: 3,
    name: "Mango",
    description: "Juicy mangoes",
    imagePath: AppImages.image3,
    price: 300,
    discountPrice: 270,
    categoryId: 1,
    isAvailable: true,
    stockQuantity: 40,
    rating: 4.8,
    reviewCount: 30,
    isFeatured: true,
    isFavorite: true,
    unit: "kg",
    weight: "1kg",
  ),
  ProductModel(
    id: 4,
    name: "Orange",
    description: "Fresh oranges",
    imagePath: AppImages.image4,
    price: 180,
    discountPrice: 150,
    categoryId: 1,
    isAvailable: true,
    stockQuantity: 35,
    rating: 4.3,
    reviewCount: 10,
    isFeatured: false,
    isFavorite: false,
    unit: "kg",
    weight: "1kg",
  ),
  ProductModel(
    id: 5,
    name: "Grapes",
    description: "Green grapes",
    imagePath: AppImages.image5,
    price: 250,
    discountPrice: 220,
    categoryId: 1,
    isAvailable: true,
    stockQuantity: 25,
    rating: 4.4,
    reviewCount: 18,
    isFeatured: false,
    isFavorite: false,
    unit: "kg",
    weight: "1kg",
  ),

  // Meats (categoryId: 2)
  ProductModel(
    id: 6,
    name: "Chicken",
    description: "Fresh chicken",
    imagePath: AppImages.image6,
    price: 500,
    discountPrice: 450,
    categoryId: 2,
    isAvailable: true,
    stockQuantity: 20,
    rating: 4.6,
    reviewCount: 25,
    isFeatured: true,
    isFavorite: false,
    unit: "kg",
    weight: "1kg",
  ),
  ProductModel(
    id: 7,
    name: "Beef",
    description: "Fresh beef",
    imagePath: AppImages.image7,
    price: 900,
    discountPrice: 850,
    categoryId: 2,
    isAvailable: true,
    stockQuantity: 15,
    rating: 4.7,
    reviewCount: 22,
    isFeatured: false,
    isFavorite: false,
    unit: "kg",
    weight: "1kg",
  ),
  ProductModel(
    id: 8,
    name: "Mutton",
    description: "Soft mutton",
    imagePath: AppImages.image8,
    price: 1200,
    discountPrice: 1100,
    categoryId: 2,
    isAvailable: true,
    stockQuantity: 10,
    rating: 4.8,
    reviewCount: 30,
    isFeatured: true,
    isFavorite: true,
    unit: "kg",
    weight: "1kg",
  ),
  ProductModel(
    id: 9,
    name: "Minced Meat",
    description: "Fine minced meat",
    imagePath: AppImages.image9,
    price: 700,
    discountPrice: 650,
    categoryId: 2,
    isAvailable: true,
    stockQuantity: 18,
    rating: 4.3,
    reviewCount: 12,
    isFeatured: false,
    isFavorite: false,
    unit: "kg",
    weight: "1kg",
  ),
  ProductModel(
    id: 10,
    name: "Chicken Wings",
    description: "Tasty wings",
    imagePath: AppImages.image10,
    price: 400,
    discountPrice: 350,
    categoryId: 2,
    isAvailable: true,
    stockQuantity: 30,
    rating: 4.1,
    reviewCount: 9,
    isFeatured: false,
    isFavorite: false,
    unit: "kg",
    weight: "1kg",
  ),
];

List<String> _features = [
  "Non-GMO",
  "Gluten-free",
  "Good source of fiber",
  "Vegan friendly",
  "Organic",
  "Freshly harvested",
  "Rich in vitamins",
  "High quality",
  "No added sugar",
  "Low fat",
  "Farm fresh",
  "Natural ingredients",
  "No preservatives",
  "Eco-friendly",
  "Locally sourced",
  "100% natural",
  "High in protein",
  "Cholesterol free",
  "Chemical free",
];
