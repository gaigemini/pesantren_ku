import 'package:pesantren_ku/utils/config/config.dart';
import 'package:flutter/material.dart';

///class custom search field dengan attribute yang sering dugnakan saja.
class SearchFieldCustom extends StatelessWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? label;
  final Color? background;
  final bool borderless;
  final ValueChanged<String>? onChanged;
  final TextCapitalization? textCapitalization;
  final ValueChanged<String>? onFieldSubmitted;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  const SearchFieldCustom({
    super.key,
    this.controller,
    this.focusNode,
    this.label,
    this.background,
    this.onChanged,
    this.textCapitalization,
    this.onFieldSubmitted,
    this.suffixIcon,
    this.prefixIcon,
    this.borderless = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10.0, 10.0, 10.0, 10.0),
      color: background ?? const Color.fromRGBO(247, 247, 247, 1),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          fillColor: ConfigColor.colorBlack,
          border: borderless == false ? OutlineInputBorder(
            borderRadius: BorderRadius.circular(3.0),
          ) : InputBorder.none,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          isDense: true,
          labelStyle: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: ConfigColor.colorMenu,
          ),
        ),
        style: TextStyle(
          fontFamily: Config.defaultFont,
          fontSize: 15,
          color: ConfigColor.colorBlack,
        ),
        focusNode: focusNode,
        textInputAction: TextInputAction.search,
        onChanged: onChanged,
        textCapitalization: textCapitalization ?? TextCapitalization.words,
        onFieldSubmitted: onFieldSubmitted,
      ),
    );
  }
}
