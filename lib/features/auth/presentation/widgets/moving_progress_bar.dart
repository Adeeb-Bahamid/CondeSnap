import 'package:flutter/material.dart';

class MovingProgressBar extends StatefulWidget {
  const MovingProgressBar({super.key});

  @override
  State<MovingProgressBar> createState() => _MovingProgressBarState();
}

class _MovingProgressBarState extends State<MovingProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 5,
      width: 150,
      child: ClipRRect(
        child: Stack(
          children: [
            Container(color: const Color(0xFF161B22)),
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return LayoutBuilder(
                  builder: (context, constraints) {
                    final maxWidth = constraints.maxWidth;
                    return Transform.translate(
                      offset:
                          Offset(_controller.value * (maxWidth + 80) - 80, 0),
                      child: Container(
                        width: 50,
                        height: 5,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Theme.of(context)
                                  .colorScheme
                                  .primary
                                  .withOpacity(0.1),
                              Theme.of(context).colorScheme.primary,
                              Theme.of(context)
                                  .colorScheme
                                  .primary
                                  .withOpacity(0.1),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
