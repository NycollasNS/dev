import 'package:flutter/material.dart';

class LabeledField extends StatelessWidget {
  const LabeledField({
    super.key,
    required this.label,
    required this.child,
    this.hint,
  });

  final String label;
  final String? hint;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label, style: Theme.of(context).textTheme.labelLarge),
            if (hint != null) ...[
              const SizedBox(width: 8),
              Text(hint!, style: Theme.of(context).textTheme.labelMedium),
            ],
          ],
        ),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}
