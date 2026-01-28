import 'package:button_app/detail_page.dart';
import 'package:button_app/food_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Recommendation {
  final String title; // The title of the recommendation.
  final String level;
  final String image;
  final Color color;
  final String duration;
  final String category;

// The subtitle of the recommendation.

  const Recommendation({
    required this.title,
    required this.level,
    required this.image,
    required this.color,
    required this.duration,
    required this.category,
  });

// The path to the recommendation's image asset.// The subtitle of the
}

class RecommendationSection extends StatelessWidget {
  final List<Recommendation> recommendations;

  const RecommendationSection({super.key, required this.recommendations});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160, // height of diet cards
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: recommendations.length,
        itemBuilder: (context, index) {
          final item = recommendations[index];
          return InkWell(
            onTap: () {
              // Convert Recommendation to FoodItem
              final food = FoodItem(
                title: item.title,
                image: item.image,
                level: item.level,
                duration: item.duration,
                category: item.category,
              );

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(food: food),
                ),
              );
            },
            child: Container(
              width: 150,
              margin: const EdgeInsets.only(left: 12),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: item.color,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  SvgPicture.asset(item.image, width: 50, height: 50),
                  const SizedBox(height: 10),
                  Text(item.title),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
