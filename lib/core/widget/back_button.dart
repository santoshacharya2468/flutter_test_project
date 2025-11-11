import 'package:flutter/material.dart';

class NavBackButton extends StatelessWidget {
  const NavBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppIconButton(
      onPressed: () {
        Navigator.pop(context);
      },
      icon: const Icon(Icons.arrow_back),
    );
  }
}

class AppIconButton extends StatelessWidget {
  final void Function()? onPressed;
  final Widget icon;
  final Color? backgroundColor;
  final double? size;
  final BoxDecoration? decoration;
  const AppIconButton(
      {super.key,
      this.onPressed,
      required this.icon,
      this.backgroundColor,
        this.decoration,
      this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size ?? 40,
      width: size ?? 40,
      decoration:decoration?? BoxDecoration(shape: BoxShape.circle, color: backgroundColor),
      child: InkWell(
        onTap: onPressed,
        child: icon,
      ),
    );
  }
}
