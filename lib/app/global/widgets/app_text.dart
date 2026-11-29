import 'package:get/get_utils/src/extensions/internacionalization.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppText extends StatelessWidget {
  const AppText(
    this.text, {
    this.style,
    this.maxLines,
    this.overflow = TextOverflow.ellipsis,
    this.textAlign,
    this.softWrap,
    super.key,
  });

  final String text;
  final TextStyle? style;
  final int? maxLines;
  final TextOverflow overflow;
  final TextAlign? textAlign;
  final bool? softWrap;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).textTheme.bodyMedium;
    final resolved = (style ?? base)?.copyWith(
      // Guarantee readable text on Meggram dark backgrounds when callers omit color.
      color: style?.color ?? base?.color ?? const Color(0xFFF8FAFC),
    );
    return Text(
      text.tr,
      style: resolved,
      maxLines: maxLines,
      overflow: maxLines != null ? overflow : null,
      textAlign: textAlign,
      softWrap: softWrap,
    );
  }
}
