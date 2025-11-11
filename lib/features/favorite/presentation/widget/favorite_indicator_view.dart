import 'package:flutter/material.dart';

class FavoriteIndicatorView extends StatelessWidget {
  const FavoriteIndicatorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.black),
      padding: const EdgeInsets.all(8),
      child: Icon(
        Icons.favorite_border,
        color: Theme.of(context).colorScheme.secondary,
      ),
    );
  }
}
