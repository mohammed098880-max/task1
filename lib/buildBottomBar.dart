import 'package:flutter/material.dart';

class BuildBottomBar extends StatelessWidget {
  final int currentPage;

  const BuildBottomBar({
    super.key,
    required this.currentPage,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(3, (index) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 6),
            height: 8,
            width: currentPage == index ? 22 :8,
            decoration: BoxDecoration(
              color: currentPage == index
                  ? const Color(0xFF9B3C82)
                  : Colors.grey.shade400,
              borderRadius: BorderRadius.circular(20),
            ),
          );
        }),
        
      ),
    );
  }
}
