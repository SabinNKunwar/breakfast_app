import 'package:button_app/category_section.dart';
import 'package:button_app/food_item.dart';
import 'package:button_app/popular_section.dart';
import 'package:button_app/recommendation_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// This is the main widget for the Home Page screen.
class HomePage extends StatefulWidget {
  final List<FoodItem> favouriteItems;
  final ValueChanged<FoodItem> onFavouriteToggle;
  // Constructor for the HomePage.
  const HomePage(
      {super.key,
      required this.favouriteItems,
      required this.onFavouriteToggle});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // A static list of breakfast categories that will be displayed on the screen.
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
      category: 'salmon-nigiri',
    ),
    Recommendation(
      title: 'canai-bread',
      level: 'Easy',
      image: 'assets/picture/canai-bread.svg',
      color: Color(0xff9DCEFF),
      duration: '20 min',
      category: 'canai-bread',
    ),
    Recommendation(
      title: 'orange-snacks',
      level: 'Easy',
      image: 'assets/picture/orange-snacks.svg',
      color: Color(0xffEEA4CE),
      duration: '10 min',
      category: 'orange-snacks',
    ),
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
      category: 'Pancake',
    ),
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
      category: 'orange-snacks',
    ),
  ];
  String _selectedCategory = 'All';
  String _searchTerm = '';

  // The build method is called by Flutter to construct the widget's UI.
  @override
  Widget build(BuildContext context) {
    final filteredRecommendations = recommendations.where((item) {
      final matchesCategory =
          _selectedCategory == 'All' || item.category == _selectedCategory;
      final matchesSearch = item.title.toLowerCase().contains(_searchTerm);
      return matchesCategory && matchesSearch;
    }).toList();

    final filteredPopular = popular.where((item) {
      final matchesCategory =
          _selectedCategory == 'All' || item.category == _selectedCategory;
      final matchesSearch = item.title.toLowerCase().contains(_searchTerm);
      return matchesCategory && matchesSearch;
    }).toList();
    // Scaffold provides the basic structure for a visual interface.
    return Scaffold(
      // The AppBar at the top of the screen.
      appBar: AppBar(
        // The title displayed in the AppBar.
        title: const Text(
          'Breakfast',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true, // Horizontally centers the title.
        backgroundColor: Colors.white, // Sets the background color of the AppBar.
        // The widget displayed at the start of the AppBar (usually a back button or menu icon).
        leading: IconButton(
          onPressed: () {
            // TODO: Implement navigation
          },
          icon: SvgPicture.asset(
            'assets/icons/Arrow_Left 2.svg',
            width: 30,
            colorFilter: const ColorFilter.mode(
              Colors.black,
              BlendMode.srcIn,
            ),
          ),
        ),
        // A list of widgets to display after the title.
        actions: [
          IconButton(
            onPressed: () {
              // TODO: Implement action
            },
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
      // The primary content of the Scaffold.
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start, // Aligns children to the start of the horizontal axis.
          children: [
            // Padding for the search bar container.
            Padding(
              padding: const EdgeInsets.all(12),
              // Container for the search bar.
              child: Container(
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                // The text input field for searching.
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search Pancake',
                    border: InputBorder.none, // Removes the default border.
                    prefixIcon:
                        const Icon(Icons.search, color: Colors.grey), // Icon at the beginning of the TextField.
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 10),
                    // Icon at the end of the TextField.
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _searchTerm = '';
                        });
                      },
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
                  onChanged: (value) {
                    setState(() {
                      _searchTerm = value.toLowerCase();
                    });
                  },
                ),
              ),
            ),
            // Padding for the 'Category' title.
            const Padding(
              padding: EdgeInsets.only(left: 12, top: 10),
              // The 'Category' title text.
              child: Text(
                'Category',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // A box to add vertical spacing.
            const SizedBox(height: 15),
            // This custom widget displays the horizontal list of breakfast categories.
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

            // Title for the recommendation section.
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
            // This custom widget displays the horizontal list of diet recommendations.
            RecommendationSection(recommendations: filteredRecommendations),

            // Title for the popular section.
            const Padding(
              padding: EdgeInsets.only(left: 12, top: 20, right: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Popular',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'See all',
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            // This custom widget displays the vertical list of popular items.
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