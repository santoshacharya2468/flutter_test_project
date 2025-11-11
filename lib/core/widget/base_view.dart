import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class BaseView extends StatelessWidget {
  final String? title;
  final Widget? leading;
  final List<Widget>? actions;
  final Widget body;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Widget? drawer;
  final Widget? endDrawer;
  final Widget Function(String? title)? titleBuilder;
  final bool automaticallyImplyLeading;
  final bool? centerTitle;
  final double? titleSpacing;
  final EdgeInsets? bodyPadding;
  final Color? backgroundColor;
  const BaseView({
    super.key,
    this.title,
    this.leading,
    this.backgroundColor,
    this.actions,
    required this.body,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.titleSpacing,
    this.bodyPadding,
    this.floatingActionButtonLocation,
    this.drawer,
    this.titleBuilder,
    this.endDrawer,
    this.automaticallyImplyLeading = true,
    this.centerTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding:
              bodyPadding ??
              const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
          child: body,
        ),
      ),
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      drawer: drawer,
      endDrawer: endDrawer,
      resizeToAvoidBottomInset: true,
      backgroundColor: backgroundColor ?? AppColors.scaffoldBackgroundColor,
      appBar: title == null
          ? null
          : AppBar(
              title: titleBuilder?.call(title) ?? Text(title ?? '',
                 style: Theme.of(context).textTheme.titleLarge,
              ),

              leading:
                  leading ??
                  (automaticallyImplyLeading == true
                      ? Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: IconButton(
                            color: AppColors.primaryColor,
                            icon: const Icon(
                              Icons.arrow_back_ios_new,
                              color: Colors.black,
                              size: 18,
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          ),
                        )
                      : null),
              backgroundColor: AppColors.scaffoldBackgroundColor,
              actions: actions,
              scrolledUnderElevation: 0,
              titleSpacing: titleSpacing,
              automaticallyImplyLeading: automaticallyImplyLeading,
              centerTitle: centerTitle ?? false,
              titleTextStyle: Theme.of(context).textTheme.titleLarge,
            ),
    );
  }
}
