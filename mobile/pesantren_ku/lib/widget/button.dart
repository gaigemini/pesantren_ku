import 'package:flutter/material.dart';
import 'package:pesantren_ku/utils/config/config.dart';

///tombol custom dengan parameter yang sering dipakai saja.
class ButtonCustom extends StatelessWidget {
  final VoidCallback? onPressed;
  final String? label;
  final Color? backgroundColor;
  final Color? fontColor;
  final double? height;
  final double? fontSize;
  final double? borderRadius;
  final EdgeInsets? padding;
  final double elevation;
  const ButtonCustom({
    super.key,
    this.onPressed,
    this.label,
    this.backgroundColor,
    this.fontColor,
    this.height,
    this.fontSize,
    this.borderRadius,
    this.padding,
    this.elevation = 5,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all(backgroundColor ?? ConfigColor.colorPrimary),
        shape: MaterialStateProperty.all(RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 8),
        ),),
        elevation: MaterialStateProperty.all(elevation),
        padding: MaterialStateProperty.all(padding ?? const EdgeInsets.symmetric(horizontal: 20, vertical: 13)),
      ),
      onPressed: onPressed,
      child: Text(
        label ?? '',
        style: TextStyle(
          fontFamily: Config.defaultFont,
          color: fontColor ?? Colors.white,
          fontWeight: FontWeight.w500,
          fontSize: fontSize ?? 16.0,
        ),
      ),
    );
  }
}
