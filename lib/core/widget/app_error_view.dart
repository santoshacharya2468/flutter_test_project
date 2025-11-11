
import 'package:dreemz/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppErrorView extends StatelessWidget {
  final String msg;
  const AppErrorView({super.key,required this.msg});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(msg,
         style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.dangerColor
         )
      ),
    );
  }
}
