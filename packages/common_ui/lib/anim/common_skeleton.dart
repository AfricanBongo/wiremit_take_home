import 'package:material_ui/material_ui.dart';

import 'common_anim.dart';
import '../theme/common_theme.dart';

/// Wraps a tree of [CommonBone] widgets with a pulsating animation.
///
/// When [enabled] flips to false the skeleton fades out and the [child]
/// fades in over [CommonAnim.skeletonReveal].
class CommonSkeleton extends StatefulWidget {
  final bool enabled;
  final Widget child;

  const CommonSkeleton({
    super.key,
    required this.enabled,
    required this.child,
  });

  @override
  State<CommonSkeleton> createState() => _CommonSkeletonState();
}

class _CommonSkeletonState extends State<CommonSkeleton>
    with TickerProviderStateMixin {
  late final AnimationController _pulse;
  late final AnimationController _reveal;
  late final Animation<double> _revealCurved;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: CommonAnim.skeletonPulse,
    );

    _reveal = AnimationController(
      vsync: this,
      duration: CommonAnim.skeletonReveal,
    );
    _revealCurved = CurvedAnimation(
      parent: _reveal,
      curve: CommonAnim.skeletonRevealCurve,
    );

    if (widget.enabled) {
      _pulse.repeat(reverse: true);
    } else {
      _reveal.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(CommonSkeleton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.enabled && !oldWidget.enabled) {
      _reveal.value = 0.0;
      _pulse.repeat(reverse: true);
    } else if (!widget.enabled && oldWidget.enabled) {
      _pulse.stop();
      _reveal.forward();
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    _reveal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled && _reveal.isCompleted) return widget.child;

    return AnimatedBuilder(
      animation: Listenable.merge([_pulse, _reveal]),
      builder: (context, _) {
        final revealValue = _revealCurved.value;
        if (revealValue >= 1.0) return widget.child;

        return Stack(
          children: [
            Opacity(opacity: revealValue, child: widget.child),
            if (revealValue < 1.0)
              Opacity(
                opacity: 1.0 - revealValue,
                child: _SkeletonPulse(
                  pulse: _pulse,
                  child: widget.child,
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Inherited widget that delivers the pulse value to [CommonBone] descendants.
class _SkeletonPulse extends InheritedWidget {
  final AnimationController pulse;

  const _SkeletonPulse({required this.pulse, required super.child});

  static AnimationController? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<_SkeletonPulse>()?.pulse;
  }

  @override
  bool updateShouldNotify(_SkeletonPulse oldWidget) => false;
}

/// A single placeholder shape that pulses between two grey tones.
///
/// Place these inside a [CommonSkeleton] wrapper. The pulse animation is
/// inherited from the nearest [CommonSkeleton] ancestor.
class CommonBone extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const CommonBone({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 6,
  });

  const CommonBone.circle({
    super.key,
    required double size,
  })  : width = size,
        height = size,
        borderRadius = size / 2;

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final pulse = _SkeletonPulse.of(context);

    if (pulse == null) {
      return SizedBox(
        width: width,
        height: height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceSoft,
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
      );
    }

    return AnimatedBuilder(
      animation: pulse,
      builder: (context, _) {
        return SizedBox(
          width: width,
          height: height,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Color.lerp(
                colors.surfaceSoft,
                colors.borderSubtle,
                pulse.value,
              ),
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
        );
      },
    );
  }
}
