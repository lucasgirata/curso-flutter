import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

class AdaptativeButton extends StatelessWidget {

  final String label;
  final VoidCallback onPressed;

  AdaptativeButton({
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Platform.isIOS
      ? CupertinoButton(
        color: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary,
        child: Text(label), 
        onPressed: onPressed,
        padding: EdgeInsets.symmetric(
          horizontal: 20,
        ),
      )
      : ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.secondary,
        ),
        child: Text(label),
        onPressed: onPressed, 
      );
  }
}