import 'package:flutter/material.dart';

class Logo extends StatelessWidget {
  final double position;
  const Logo({
    super.key,
    required this.position,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // width: MediaQuery.of(context).size.width * 0.9,
      child: Stack(
        children: [
          Image.asset(
            'asset/images/logo.png',
            width: MediaQuery.of(context).size.width * 0.8,
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: position,
            child: Image.asset(
              'asset/images/codeSnap.png',
              width: MediaQuery.of(context).size.width * 0.8,
            ),
          ),
        ],
      ),
    );
  }
}
