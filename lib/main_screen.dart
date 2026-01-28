import 'package:button_app/favourite_page.dart';
import 'package:button_app/food_item.dart';
import 'package:button_app/home.dart';
import 'package:button_app/popular_section.dart';
import 'package:button_app/profile_page.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final List<FoodItem> _favouriteItems = [];

  void _toggleFavourite(FoodItem food) {
    setState(() {
      if (_favouriteItems.contains(food)) {
        _favouriteItems.remove(food);
      } else {
        _favouriteItems.add(food);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // We need to pass the favorites list and the toggle function to the pages.
    final List<Widget> pages = [
      HomePage(
        favouriteItems: _favouriteItems,
        onFavouriteToggle: _toggleFavourite,
      ),
      FavouritesPage(favouriteItems: _favouriteItems),
      const ProfilePage(),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favourites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
