import 'package:flutter/material.dart';

import '../../../../core/widget/logo.dart';
import '../widgets/moving_progress_bar.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const Logo(position: 10),
              Text('Smart code snippet manager'.toUpperCase()),
              SizedBox(height: MediaQuery.of(context).size.height * 0.2),
              const MovingProgressBar(),
            ],
          ),
        ),
      ),
    );
  }
}
