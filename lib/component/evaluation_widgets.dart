import 'package:flutter/material.dart';

import 'app_theme.dart';

class ScoreRow extends StatelessWidget {
  const ScoreRow(this.label, this.score, {super.key});

  final String label, score;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      children: [
        Expanded(child: Text(label)),
        Text(
          score,
          style: const TextStyle(
            color: AppColors.blue,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}
