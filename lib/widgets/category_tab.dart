import 'package:flutter/material.dart';

class CategoryTab extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryTab({
    Key? key,
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 20.0), // increased padding
        child: Column(
          children: [
            Container(
              height: 65,
              width: 65,
              decoration: BoxDecoration(
                color: isSelected ? Colors.transparent : Colors.transparent, // always transparent background
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? Colors.black : Colors.grey.shade300,
                  width: isSelected ? 2 : 1, // darker border if active
                ),
              ),
              child: Icon(
                icon,
                color: Colors.black, // Icons are mostly black or dark grey in both states as per design
                size: 28,
              ),
            ),
            const SizedBox(height: 10),
            // Material wrapper prevents red text when outside standard Scaffold routing structures
            Material(
              type: MaterialType.transparency,
              child: Text(
                title,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.w900 : FontWeight.w600,
                  color: isSelected ? Colors.black : Colors.grey.shade600,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
