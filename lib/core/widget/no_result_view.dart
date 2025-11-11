import 'package:flutter/material.dart';

class NoResultView extends StatelessWidget {
  final String message;
  const NoResultView({super.key, this.message = "no result found"});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(message));
  }
}
