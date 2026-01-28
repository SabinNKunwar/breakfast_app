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

class PopularSection extends StatefulWidget {
  final List<Popular> popular;

  const PopularSection({super.key, required this.popular});

  @override
  State<PopularSection> createState() => _PopularSectionState();
}

class _PopularSectionState extends State<PopularSection> {
  final List<int> _favoriteIndexes = [];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      scrollDirection: Axis.vertical,
      itemCount: widget.popular.length,
      itemBuilder: (context, index) {
        final item = widget.popular[index];
        final isFavorited = _favoriteIndexes.contains(index);

        return InkWell(
          onTap: () {
            final food = FoodItem(
              title: item.title,
              image: item.image,
              level: item.level,
              duration: item.duration,
              category: item.category,
              kcal: item.kcal,
            );
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailPage(food: food),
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
                // IMAGE (LEFT)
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

                // TEXT (RIGHT)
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
                        "${item.level} | ${item.duration} | ${item.kcal}",
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (isFavorited) {
                        _favoriteIndexes.remove(index);
                      } else {
                        _favoriteIndexes.add(index);
                      }
                    });
                  },
                  icon: Icon(
                    isFavorited ? Icons.favorite : Icons.favorite_border,
                    color: Colors.red,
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
