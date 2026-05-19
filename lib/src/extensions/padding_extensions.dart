import 'package:flutter/material.dart';

extension PaddingExt on Widget {
  Widget addPadding(EdgeInsetsGeometry padding) => Padding(padding: padding, child: this);

  Widget addGesture(GestureTapCallback onTap) => GestureDetector(onTap: onTap, child: this);

  Container addGradient({
    Color startColor = Colors.white,
    Color endColor = Colors.green,
    EdgeInsetsGeometry? padding,
    Color? color,
    BorderRadiusGeometry? borderRadius,
    Size? size,
    ShapeBorder? shape,
  }) {
    if (shape != null) {
      if (size != null) {
        return Container(
          width: size.width,
          height: size.height,
          color: color,
          padding: padding,
          decoration: ShapeDecoration(gradient: LinearGradient(colors: [startColor, endColor]), shape: shape),
          child: this,
        );
      }
      return Container(
        color: color,
        padding: padding,
        decoration: ShapeDecoration(gradient: LinearGradient(colors: [startColor, endColor]), shape: shape),
        child: this,
      );
    }
    if (size != null) {
      return Container(
        width: size.width,
        height: size.height,
        color: color,
        padding: padding,
        decoration: BoxDecoration(gradient: LinearGradient(colors: [startColor, endColor]), borderRadius: borderRadius),
        child: this,
      );
    }
    return Container(
      color: color,
      padding: padding,
      decoration: BoxDecoration(gradient: LinearGradient(colors: [startColor, endColor]), borderRadius: borderRadius),
      child: this,
    );
  }

  Widget addRadius(double radius, {BorderRadius? borderRadius}) =>
      ClipRRect(borderRadius: borderRadius ?? BorderRadius.circular(radius), child: this);

  Widget addRichText(
    String oneStr,
    String twoStr, {
    double? space,
    Color? oneColor,
    Color? twoColor,
    bool firstBold = false,
    double? fontSize,
  }) {
    return RichText(
      text: TextSpan(children: [
        TextSpan(
          text: oneStr,
          style: TextStyle(color: oneColor ?? Colors.white, fontWeight: firstBold ? FontWeight.bold : null, fontSize: fontSize),
        ),
        TextSpan(
          text: twoStr,
          style: TextStyle(color: twoColor ?? Colors.orange, fontSize: fontSize),
        ),
      ]),
    );
  }

  Widget addExpand({int flex = 1}) => Expanded(flex: flex, child: this);

  Widget addGradientAppbar({double height = 56}) =>
      PreferredSize(preferredSize: Size.fromHeight(height), child: addGradient());

  Widget addVisibility(bool visible) => Visibility(visible: visible, child: this);

  Widget addContainer({
    Color color = Colors.white,
    double? width,
    double? height,
    EdgeInsetsGeometry? padding,
    AlignmentGeometry? alignment,
    EdgeInsetsGeometry? margin,
    double radius = 5,
    bool isShadow = false,
  }) {
    return Container(
      alignment: alignment,
      padding: padding,
      margin: margin,
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: isShadow
            ? [BoxShadow(color: Colors.cyan.withValues(alpha: 0.2), offset: const Offset(0, 0.5), blurRadius: 5.0, spreadRadius: 3)]
            : null,
      ),
      child: this,
    );
  }

  Widget addAspectRatio(double aspectRatio) => AspectRatio(aspectRatio: aspectRatio, child: this);

  Widget addSmallCirclePoint({bool hidden = true}) {
    return Stack(
      children: [
        Align(child: this),
        Align(
          alignment: Alignment.topRight,
          child: Visibility(
            visible: hidden,
            child: Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(2.5)),
            ),
          ),
        ),
      ],
    );
  }
}
