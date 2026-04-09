import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';

class TextWidgets extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? textColor;
  final TextOverflow? textOverflow;
  final TextStyle? style;
  final TextDecoration ? decoration;

  const TextWidgets({
    super.key,
    required this.text,
    this.textAlign,
    this.fontSize,
    this.fontWeight,
    this.textColor,
    this.textOverflow,
    this.style, this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign ?? TextAlign.center,
      maxLines: 2,
      style: style ?? GoogleFonts.roboto(
        fontSize: fontSize ?? 14,
        fontWeight: fontWeight ?? FontWeight.normal,
          color: textColor ?? Colors.black,
        height: 1,
        decoration: decoration,
      ),
    );
  }
}
