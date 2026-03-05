import 'package:flutter/material.dart';
import '../models/food_item.dart';
import '../data/mock_data.dart';
import '../widgets/category_tab.dart';
import '../widgets/food_card.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedCategory = categories.first;

  @override
  Widget build(BuildContext context) {
    List<FoodItem> items = getMockData(selectedCategory);

    return Scaffold(
      backgroundColor: const Color(0xFFFFF9F5), // Softer warm peach background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.black, size: 28),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 24.0),
            child: Icon(Icons.account_circle_outlined, color: Colors.black, size: 32),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          const Padding(
            padding: EdgeInsets.only(left: 24.0, top: 16.0, right: 24.0, bottom: 8.0),
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'I want to ',
                    style: TextStyle(
                      fontSize: 34, 
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.5,
                      fontFamily: 'Roboto', // Ideally Google fonts here
                    ),
                  ),
                  TextSpan(
                    text: 'Eat',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                      decoration: TextDecoration.underline,
                      decorationThickness: 2,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Category Tabs
          SizedBox(
            height: 110, // Increased height to prevent bottom overflow
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                String category = categories[index];
                return CategoryTab(
                  title: category,
                  icon: getIconForCategory(category),
                  isSelected: selectedCategory == category,
                  onTap: () {
                    setState(() {
                      selectedCategory = category;
                    });
                  },
                );
              },
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Grid View
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.72, // Adjust card proportion to match image
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return FoodCard(
                    item: items[index],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(item: items[index]),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(top: 24, bottom: 32, left: 24, right: 24),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF9F5), // Match scaffold background
          boxShadow: [
            BoxShadow(
              color: Colors.white.withValues(alpha: 0.1), // Very subtle shadow
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24), // Pill shape for bottom bar
            border: Border.all(color: Colors.grey.shade300, width: 1), // Light border
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '2 Items | \$45',
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Delivery Charges Included',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 11, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              const Text(
                'View Cart',
                style: TextStyle(
                  fontWeight: FontWeight.w900, 
                  fontSize: 14,
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
