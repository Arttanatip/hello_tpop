import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PurchaseSkeleton extends StatelessWidget {
  const PurchaseSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      effect: const ShimmerEffect(
        baseColor: Color(0xFF2A2A2A),
        highlightColor: Color(0xFF1A1A1A),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8),
            color: const Color(0xFF1A1A1A),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Bone.icon(size: 16),
                const SizedBox(width: 6),
                Bone.text(width: 80, fontSize: 13),
                const SizedBox(width: 4),
                Bone.text(width: 48, fontSize: 13),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildSection(
                  child: Row(
                    children: [
                      Bone(
                        width: 48,
                        height: 48,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Bone.text(width: 160, fontSize: 14),
                            const SizedBox(height: 2),
                            Bone.text(width: 200, fontSize: 12),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _buildSection(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Bone.text(width: 72, fontSize: 14),
                      const SizedBox(height: 12),
                      ...List.generate(
                        3,
                        (i) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Bone.text(width: 130, fontSize: 14),
                                  const SizedBox(height: 2),
                                  Bone.text(width: 90, fontSize: 12),
                                ],
                              ),
                              const Spacer(),
                              Bone.text(width: 70, fontSize: 13),
                            ],
                          ),
                        ),
                      ),
                      const Divider(color: Color(0xFF2A2A2A), height: 20),
                      Row(
                        children: [
                          Bone.text(width: 150, fontSize: 13),
                          const Spacer(),
                          Bone.text(width: 55, fontSize: 13),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Bone.text(width: 210, fontSize: 13),
                          const Spacer(),
                          Bone.text(width: 55, fontSize: 13),
                        ],
                      ),
                      const Divider(color: Color(0xFF2A2A2A), height: 20),
                      Row(
                        children: [
                          Bone.text(width: 75, fontSize: 15),
                          const Spacer(),
                          Bone.text(width: 90, fontSize: 18),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _buildSection(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Bone.text(width: 110, fontSize: 14),
                      const SizedBox(height: 12),
                      ...List.generate(
                        3,
                        (i) => Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 14,),
                          decoration: BoxDecoration(
                            color: const Color(0xFF111111),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.08),
                            ),
                          ),
                          child: Bone.text(width: 120, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({required Widget child}) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
        ),
        child: child,
      );
}
