import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TabSkeleton extends StatelessWidget {
  final int tabCount;

  const TabSkeleton({super.key, this.tabCount = 2});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      effect: const ShimmerEffect(
        baseColor: Color(0xFF2A2A2A),
        highlightColor: Color(0xFF1A1A1A),
      ),
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: List.generate(tabCount, (i) {
            return Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: i == 0
                      ? const Color(0xFFE91E8C).withValues(alpha: 0.4)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Center(
                  child: Bone.text(width: 60, fontSize: 13),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

