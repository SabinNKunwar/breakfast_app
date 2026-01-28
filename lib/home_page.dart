import 'package:button_app/category_section.dart';
import 'package:button_app/food_item.dart';
import 'package:button_app/popular_section.dart';
import 'package:button_app/recommendation_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomePage extends StatefulWidget {
  final List<FoodItem> favouriteItems;
  final Function(FoodItem) onFavouriteToggle;

  const HomePage({
    super.key,
    required this.favouriteItems,
    required this.onFavouriteToggle,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const List<BreakfastCategory> categories = [
    BreakfastCategory(
      name: 'Pie',
      image: 'assets/picture/pie.svg',
      color: Color(0xff9DCEFF),
    ),
    BreakfastCategory(
      name: 'Pancake',
      image: 'assets/picture/thin-pancakes.svg',
      color: Color(0xffEEA4CE),
    ),
    BreakfastCategory(
      name: 'orange-snacks',
      image: 'assets/picture/orange-snacks.svg',
      color: Color(0xff9DCEFF),
    ),
    BreakfastCategory(
      name: 'salmon-nigiri',
      image: 'assets/picture/salmon-nigiri.svg',
      color: Color(0xffEEA4CE),
    ),
    BreakfastCategory(
      name: 'canai-bread',
      image: 'assets/picture/canai-bread.svg',
      color: Color(0xff9DCEFF),
    )
  ];
  static const List<Recommendation> recommendations = [
    Recommendation(
        title: 'Salmon Nigiri',
        level: 'Easy',
        image: 'assets/picture/salmon-nigiri.svg',
        color: Color(0xffEEA4CE),
        duration: '30min',
        category: 'salmon-nigiri'),
    Recommendation(
        title: 'canai-bread',
        level: 'Easy',
        image: 'assets/picture/canai-bread.svg',
        color: Color(0xff9DCEFF),
        duration: '20 min',
        category: 'canai-bread'),
    Recommendation(
        title: 'orange-snacks',
        level: 'Easy',
        image: 'assets/picture/orange-snacks.svg',
        color: Color(0xffEEA4CE),
        duration: '10 min',
        category: 'orange-snacks'),
    Recommendation(
      title: 'Pancake',
      level: 'Easy',
      image: 'assets/picture/thin-pancakes.svg',
      color: Color(0xffEEA4CE),
      duration: '20 min',
      category: 'Pancake',
    ),
    Recommendation(
      title: 'Pie',
      level: 'Hard',
      image: 'assets/picture/pie.svg',
      color: Color(0xff9DCEFF),
      duration: '25 min',
      category: 'Pie',
    ),
  ];

  static const List<Popular> popular = [
    Popular(
        title: 'Pancake',
        level: 'Easy',
        image: 'assets/picture/thin-pancakes.svg',
        color: Color(0xffEEA4CE),
        duration: '20 min',
        kcal: '200kcal',
        category: 'Pancake'),
    Popular(
      title: 'Pie',
      level: 'Hard',
      image: 'assets/picture/pie.svg',
      color: Color(0xff9DCEFF),
      duration: '15 min',
      kcal: '150kcal',
      category: 'Pie',
    ),
    Popular(
        title: 'orange-snacks',
        level: 'Easy',
        image: 'assets/picture/orange-snacks.svg',
        color: Color(0xffEEA4CE),
        duration: '25 min',
        kcal: '225kcal',
        category: 'orange-snacks'),
  ];
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final filteredRecommendations = _selectedCategory == 'All'
        ? recommendations
        : recommendations
            .where((item) => item.category == _selectedCategory)
            .toList();

    final filteredPopular = _selectedCategory == 'All'
        ? popular
        : popular.where((item) => item.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Breakfast',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {},
          icon: SvgPicture.asset(
            'assets/icons/Arrow_Left 2.svg',
            width: 30,
            colorFilter: const ColorFilter.mode(
              Colors.black,
              BlendMode.srcIn,
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(
              'assets/icons/dots.svg',
              width: 20,
              colorFilter: const ColorFilter.mode(
                Colors.black,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Container(
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search Pancake',
                    border: InputBorder.none,
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 10),
                    suffixIcon: IconButton(
                      onPressed: () {},
                      icon: SvgPicture.asset(
                        'assets/icons/Filter.svg',
                        width: 20,
                        height: 20,
                        colorFilter: const ColorFilter.mode(
                          Colors.black,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(left: 12, top: 10),
              child: Text(
                'Category',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 15),
            CategorySection(
              categories: categories,
              selectedCategory: _selectedCategory,
              onCategorySelected: (category) {
                setState(() {
                  if (_selectedCategory == category) {
                    _selectedCategory = 'All';
                  } else {
                    _selectedCategory = category;
                  }
                });
              },
            ),
            const Padding(
              padding: EdgeInsets.only(left: 12, top: 20),
              child: Text(
                'Recommendation for diet',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 15),
            RecommendationSection(recommendations: filteredRecommendations),
            const Padding(
              padding: EdgeInsets.only(left: 12, top: 20, right: 12),
              child: Text(
                'Popular',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 15),
            PopularSection(
              popular: filteredPopular,
              favouriteItems: widget.favouriteItems,
              onFavouriteToggle: widget.onFavouriteToggle,
            ),
          ],
        ),
      ),
    );
  }
}
