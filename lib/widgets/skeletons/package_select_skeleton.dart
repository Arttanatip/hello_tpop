import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PackageSelectSkeleton extends StatelessWidget {
  final int itemCount;

  const PackageSelectSkeleton({super.key, this.itemCount = 10});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      effect: const ShimmerEffect(
        baseColor: Color(0xFF2A2A2A),
        highlightColor: Color(0xFF1A1A1A),
      ),
      child: ListView.builder(
        padding: const EdgeInsets.only(bottom: 120),
        itemCount: itemCount,
        itemBuilder: (context, index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Bone.text(width: 80, fontSize: 15),
                  const Spacer(),
                  Bone.text(width: 60, fontSize: 15),
                ],
              ),
              const SizedBox(height: 8),
              Bone.text(width: double.infinity, fontSize: 12),
              const SizedBox(height: 4),
              Bone.text(width: 180, fontSize: 12),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Bone.circle(size: 30),
                  const SizedBox(width: 14),
                  Bone.text(width: 16, fontSize: 15),
                  const SizedBox(width: 14),
                  Bone.circle(size: 30),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
