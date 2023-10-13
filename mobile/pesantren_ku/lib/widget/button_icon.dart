import 'package:flutter/material.dart';

///class untuk menampilkan tombol dengan icon.
class ButtonIcon extends StatelessWidget {
  final IconData icon;
  final Color? iconColor;
  final double? iconSize;
  final VoidCallback? onPressed;
  const ButtonIcon(this.icon, {
    super.key,
    this.iconColor,
    this.iconSize,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Icon(
        icon,
        size: iconSize ?? 20,
        color: iconColor ?? Colors.black54,
      ),
    );
  }
}
