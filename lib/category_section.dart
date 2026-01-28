 import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Defines the data structure for a single breakfast category.
class BreakfastCategory {
  final String name; // The name of the category (e.g., 'Pie').
  final String image; // The path to the category's image asset.
  final Color color; // The background color for the category tile.

  // Constructor for the BreakfastCategory class.
  const BreakfastCategory({
    required this.name,
    required this.image,
    required this.color,
  });
}

// This widget displays the horizontal list of breakfast categories.
class CategorySection extends StatelessWidget {
  final List<BreakfastCategory> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;


  // Constructor for the CategorySection widget.

  const CategorySection({
    super.key,
    required this.categories,
  required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    // A container for the horizontal list of categories.
    return SizedBox(
      height: 120, // Constrains the height of the ListView.
      // A scrollable list of widgets arranged horizontally.
      child: ListView.builder(
        scrollDirection: Axis.horizontal, // Makes the list scroll horizontally.
        itemCount: categories.length, // The number of items in the list.
        // A function that provides a widget for each item in the list.
        itemBuilder: (context, index) {
          final category = categories[index];
          // The visual representation of a single category item.
          return GestureDetector(
            onTap: () {
              onCategorySelected(category.name);
            },
            child: Container(
            width: 100,
            margin: const EdgeInsets.only(left: 12),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: selectedCategory == category.name
                  ? category.color
                  : Colors.grey.shade200,
              borderRadius: BorderRadius.circular(15),

            ),
            // Arranges the icon and text vertically.
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // Centers the content vertically.
              children: [
                // The SVG image for the category.
                SvgPicture.asset(
                  category.image,
                  width: 40,
                  height: 40,
                ),

                // The name of the category.
                Text(
                  category.name,
                  style:  TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: selectedCategory == category.name
                        ? Colors.black
                        : Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            ),
          );
        },
      ),
    );
  }
}
