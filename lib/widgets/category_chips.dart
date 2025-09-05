import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/news_controller.dart';

class CategoryChips extends StatelessWidget {
  final NewsController controller = Get.find<NewsController>();

  // Color _getSelectedColor(String category) {
  //   switch (category) {
  //     case 'business':
  //       return Colors.orange;
  //     case 'entertainment':
  //       return Colors.purple;
  //     case 'health':
  //       return Colors.red;
  //     case 'science':
  //       return Colors.teal;
  //     case 'sports':
  //       return Colors.green;
  //     case 'technology':
  //       return Colors.blue;
  //     default:
  //       return Colors.black;
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: controller.categories.length,
        itemBuilder: (context, index) {
          final category = controller.categories[index];

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Obx(() {
              final isSelected = controller.selectedCategory.value == category.name;

              // print('Building ${category.name}: isSelected=$isSelected, selectedCategory=${controller.selectedCategory.value}',);

              return GestureDetector(
                onTap: () {
                  controller.selectedCategory.value = category.name;
                  controller.fetchNewsByCategory(category.name);
                },
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: isSelected ? Color(0xFF175270) : Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: isSelected ? [
                      BoxShadow(
                        color: Color(0xFF175270).withOpacity(0.3),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ] : [],
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        category.icon,
                        size: 16,
                        color: isSelected ? Colors.white : Colors.grey[700],
                      ),
                      const SizedBox(width: 6),
                      Text(
                        category.displayName,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.grey[700],
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}