import 'package:flutter/material.dart';

class NeonRunnerBorder extends StatefulWidget {
  final Widget child;
  final bool isActive;

  const NeonRunnerBorder({
    super.key,
    required this.child,
    required this.isActive,
  });

  @override
  State<NeonRunnerBorder> createState() => _NeonRunnerBorderState();
}

class _NeonRunnerBorderState extends State<NeonRunnerBorder>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration:  Duration(seconds: 2),
    );

    if (widget.isActive) _controller.repeat();
  }

  @override
  void didUpdateWidget(covariant NeonRunnerBorder oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isActive) {
      _controller.repeat();
    } else {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),

            // 🔥 outer purple glow
            boxShadow: [
              if (widget.isActive)
                BoxShadow(
                  color: Colors.deepPurpleAccent.withOpacity(0.6),
                  blurRadius: 35,
                  spreadRadius: 6,
                ),
            ],
          ),
          child: Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),

              // 🔥 moving neon stroke
              gradient: SweepGradient(
                startAngle: 0,
                endAngle: 6.28,
                transform:
                    GradientRotation(_controller.value * 6.28),
                colors: const [
                  Colors.transparent,
                  Colors.cyan,
                  Colors.pink,
                  Colors.transparent,
                ],
                stops: const [0.75, 1.85, 1.95, 1],
              ),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(40),
              ),
              child: widget.child,
            ),
          ),
        );
      },
    );
  }
}