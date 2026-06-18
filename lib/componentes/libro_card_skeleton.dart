import 'package:flutter/material.dart';

class LibroCardSkeleton extends StatefulWidget {
  const LibroCardSkeleton({super.key});

  @override
  State<LibroCardSkeleton> createState() => _LibroCardSkeletonState();
}

class _LibroCardSkeletonState extends State<LibroCardSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: 0.45,
      end: 0.9,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _box({
    required double height,
    double? width,
    double radius = 16,
  }) {
    return FadeTransition(
      opacity: _animation,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: const Color(0xFFE8E0D5),
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: const Color(0xFFFFFDFC),
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            offset: const Offset(0, 10),
            color: Colors.black.withOpacity(0.06),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _box(height: double.infinity, radius: 0),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _box(height: 18, width: 180),
                  const SizedBox(height: 10),
                  _box(height: 14, width: 120),
                  const SizedBox(height: 14),
                  _box(height: 12, width: double.infinity),
                  const SizedBox(height: 8),
                  _box(height: 12, width: 150),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _box(height: 18, width: 80),
                      const Spacer(),
                      _box(height: 30, width: 78, radius: 999),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _box(height: 48, width: double.infinity, radius: 18),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}