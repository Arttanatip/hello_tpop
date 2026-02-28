import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PurchaseHistorySkeleton extends StatelessWidget {
  final int itemCount;

  const PurchaseHistorySkeleton({super.key, this.itemCount = 5});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Skeletonizer(
            enabled: true,
            effect: const ShimmerEffect(
              baseColor: Color(0xFF2A2A2A),
              highlightColor: Color(0xFF1A1A1A),
            ),
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
              itemCount: itemCount,
              itemBuilder: (context, index) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1A),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.06),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Bone.text(width: 180, fontSize: 18),
                        const Spacer(),
                        Bone.text(width: 55, fontSize: 11),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Bone.text(width: 200, fontSize: 12),
                    const Divider(color: Color(0xFF2A2A2A), height: 20),
                    Row(
                      children: [
                        Bone.text(width: 80, fontSize: 12),
                        const Spacer(),
                        Bone.text(width: 70, fontSize: 14),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Bone.text(width: 140, fontSize: 11),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
