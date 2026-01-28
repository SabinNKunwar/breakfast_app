import 'package:button_app/detail_page.dart';
import 'package:button_app/food_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Popular {
  final String title;
  final String level;
  final String image;
  final Color color;
  final String duration;
  final String kcal;
  final String category;

  const Popular({
    required this.title,
    required this.level,
    required this.image,
    required this.color,
    required this.duration,
    required this.kcal,
    required this.category,
  });
}

class PopularSection extends StatelessWidget {
  final List<Popular> popular;
  final List<FoodItem> favouriteItems;
  final Function(FoodItem) onFavouriteToggle;

  const PopularSection({
    super.key,
    required this.popular,
    required this.favouriteItems,
    required this.onFavouriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: popular.length,
      itemBuilder: (context, index) {
        final item = popular[index];
        final foodItem = FoodItem(
          title: item.title,
          image: item.image,
          level: item.level,
          duration: item.duration,
          category: item.category,
          kcal: item.kcal,
          color: item.color,
        );
        final isFavorited = favouriteItems.any((fav) => fav.title == item.title);

        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailPage(food: foodItem),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SvgPicture.asset(item.image),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${item.level} | ${item.duration} | ${item.kcal}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => onFavouriteToggle(foodItem),
                  icon: Icon(
                    isFavorited ? Icons.favorite : Icons.favorite_border,
                    color: isFavorited ? Colors.red : Colors.grey,
                    size: 24,
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
