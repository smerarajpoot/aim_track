import 'package:aim_track/colors.dart';
import 'package:flutter/material.dart';

const _base = Color(0xFFE9DDFF);
const _highlight = Color(0xFFF7F2FF);

class Shimmer extends StatefulWidget {
  final Widget child;
  const Shimmer({super.key, required this.child});

  @override
  State<Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<Shimmer> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            return LinearGradient(
              colors: const [_base, _highlight, _base],
              stops: const [0.25, 0.5, 0.75],
              transform: _SlideTransform(_controller.value),
            ).createShader(bounds);
          },
          child: child,
        );
      },
    );
  }
}

class _SlideTransform extends GradientTransform {
  final double progress;
  const _SlideTransform(this.progress);

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(bounds.width * (progress * 3 - 1.5), 0, 0);
  }
}

class SkeletonBox extends StatelessWidget {
  final double? width;
  final double height;
  final double radius;

  const SkeletonBox({
    super.key,
    this.width,
    required this.height,
    this.radius = 6,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

BoxDecoration _cardDecoration() {
  return BoxDecoration(
    color: AppColors.cardFill,
    border: Border.all(color: AppColors.outline),
    borderRadius: BorderRadius.circular(12),
  );
}

class SessionsCardSkeleton extends StatelessWidget {
  final int count;
  const SessionsCardSkeleton({super.key, this.count = 3});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: _cardDecoration(),
      child: Shimmer(
        child: Column(
          children: [
            for (int i = 0; i < count; i++) ...[
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SkeletonBox(width: 110, height: 14),
                        SizedBox(height: 6),
                        SkeletonBox(width: 150, height: 12),
                      ],
                    ),
                    SkeletonBox(width: 72, height: 24, radius: 8),
                  ],
                ),
              ),
              if (i != count - 1) const Divider(height: 1, color: Colors.white),
            ],
          ],
        ),
      ),
    );
  }
}

class ProgressCardSkeleton extends StatelessWidget {
  const ProgressCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: _cardDecoration(),
      child: const Shimmer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SkeletonBox(width: 140, height: 14),
            SizedBox(height: 8),
            SkeletonBox(width: double.infinity, height: 90, radius: 8),
            SizedBox(height: 6),
            SkeletonBox(width: double.infinity, height: 10),
          ],
        ),
      ),
    );
  }
}
