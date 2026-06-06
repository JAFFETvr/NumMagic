import 'package:flutter/material.dart';

class IntentosIndicator extends StatelessWidget {
  final int intentosUsados;
  final int intentosMaximos;

  const IntentosIndicator({
    super.key,
    required this.intentosUsados,
    required this.intentosMaximos,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(intentosMaximos, (index) {
        final bool usado = index < intentosUsados;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Icon(
            Icons.circle,
            size: 20,
            color: usado ? Colors.red.shade300 : Colors.green.shade400,
          ),
        );
      }),
    );
  }
}
