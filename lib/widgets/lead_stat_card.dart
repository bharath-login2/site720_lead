import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:login2/core/theme/app_colors.dart';

class LeadStatCard extends StatelessWidget {
  final String title;
  final String tooltip;
  final GlobalKey<State<Tooltip>> tooltipKey;
  final String? value;
  final List<Color> colors; // colors.first is used as the accent
  final VoidCallback onTap;
  final VoidCallback onProgressTap;

  const LeadStatCard({
    super.key,
    required this.title,
    required this.tooltip,
    required this.tooltipKey,
    required this.value,
    required this.colors,
    required this.onTap,
    required this.onProgressTap,
  });

  @override
  Widget build(BuildContext context) {
    const radius = 18.0;
    const stripWidth = 5.0;
    final accent = colors.first;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: accent.withOpacity(0.12)),
        // glow
        boxShadow: [
          BoxShadow(
            color: accent.withOpacity(0.28),
            blurRadius: 18,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: accent.withOpacity(0.10),
            blurRadius: 6,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Stack(
              children: [
                // soft glow wash coming from the left edge
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          accent.withOpacity(0.10),
                          accent.withOpacity(0.0),
                        ],
                        stops: const [0.0, 0.6],
                      ),
                    ),
                  ),
                ),
                // left border strip
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  width: stripWidth,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: colors,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    stripWidth + 12,
                    12,
                    12,
                    12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => (tooltipKey.currentState as dynamic)
                                ?.ensureTooltipVisible(),
                            child: Tooltip(
                              key: tooltipKey,
                              message: tooltip,
                              padding: const EdgeInsets.all(10),
                              child: Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.primaryContainer,
                                ),
                                child: Center(
                                  child: Text(
                                    '?',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: accent,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      value == null
                          ? const SkeletonBox(
                              width: 52,
                              height: 26,
                              radius: 8,
                            )
                          : Text(
                              value!,
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w800,
                                color: accent,
                                height: 1,
                                shadows: [
                                  Shadow(
                                    color: accent.withOpacity(0.25),
                                    blurRadius: 10,
                                  ),
                                ],
                              ),
                            ),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'View Leads',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.onSurfaceVariant,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          InkWell(
                            onTap: onProgressTap,
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              width: 32,
                              height: 32,
                              padding: const EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                color: AppColors.primaryContainer,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Image.asset(
                                'assets/icons/lineSegment.png',
                                color: accent,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Shimmer placeholder block
class SkeletonBox extends StatelessWidget {
  final double? width;
  final double height;
  final double radius;
  final bool onDark; // true when shown on a colored card
  const SkeletonBox({
    super.key,
    this.width,
    required this.height,
    this.radius = 8,
    this.onDark = false,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: onDark
          ? Colors.white.withOpacity(0.25)
          : const Color(0xFFEADDE0),
      highlightColor: onDark
          ? Colors.white.withOpacity(0.55)
          : const Color(0xFFF8F1F3),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}

/// Full-screen skeleton shown while the dashboard loads
class DashboardSkeleton extends StatelessWidget {
  const DashboardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Row(
            children: List.generate(
              4,
              (_) => const Padding(
                padding: EdgeInsets.only(right: 14),
                child: SkeletonBox(width: 64, height: 64, radius: 14),
              ),
            ),
          ),
          const SizedBox(height: 20),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 1.25,
            children: List.generate(
              6,
              (_) => const SkeletonBox(height: 100, radius: 18),
            ),
          ),
        ],
      ),
    );
  }
}
/// Maroon gradient "Add Leads" button
class AddLeadButton extends StatelessWidget {
  final VoidCallback onTap;
  const AddLeadButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withOpacity(0.25),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.add_circle_outline, color: Colors.white, size: 18),
                SizedBox(width: 6),
                Text(
                  'Add Leads',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Rounded soft-tinted icon button (search, call history, calendar...)
class ActionIconButton extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;
  const ActionIconButton({super.key, required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.primaryColor.withOpacity(0.15)),
          ),
          child: Center(child: child),
        ),
      ),
    );
  }
}
