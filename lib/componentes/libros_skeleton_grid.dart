import 'package:flutter/material.dart';

import 'libro_card_skeleton.dart';

class LibrosSkeletonGrid extends StatelessWidget {
  const LibrosSkeletonGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    int crossAxisCount = 4;
    if (screenWidth < 1280) crossAxisCount = 3;
    if (screenWidth < 920) crossAxisCount = 2;
    if (screenWidth < 640) crossAxisCount = 1;

    return GridView.builder(
      padding: EdgeInsets.zero,
      itemCount: 8,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 0.62,
      ),
      itemBuilder: (context, index) {
        return const LibroCardSkeleton();
      },
    );
  }
}