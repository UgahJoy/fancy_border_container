import 'package:flutter/material.dart';

class FancyBorderContainer extends StatelessWidget {
  final LinearGradient? outterBorderGradient;
  final EdgeInsets? outterBorderPadding;
  final EdgeInsets? outterBorderMargin;
  final BorderRadiusGeometry? outerBorderRadius;
  final Widget child;
  final AlignmentGeometry? contentAlignment;
  final EdgeInsetsGeometry? contentPadding;
  final Decoration? contentDecoration;
  final Decoration? contentForegroundDecoration;
  final double? contentWidth;
  final double? contentHeight;
  final BoxConstraints? contentConstraints;
  final EdgeInsetsGeometry? contentMargin;
  final Matrix4? contentTransform;
  final AlignmentGeometry? contentTransformAlignment;
  final Clip contentDecorationClipBehavior;
  final Color? contentColor;
  final Color? outterBorderSingleColor;
  const FancyBorderContainer({
    super.key,
    this.outterBorderGradient,
    this.contentPadding,
    this.outerBorderRadius,
    this.outterBorderSingleColor,
    required this.child,
    this.outterBorderMargin,
    this.outterBorderPadding,
    this.contentAlignment,
    this.contentConstraints,
    this.contentColor,
    this.contentDecoration,
    this.contentDecorationClipBehavior = Clip.none,
    this.contentForegroundDecoration,
    this.contentHeight,
    this.contentMargin,
    this.contentTransform,
    this.contentTransformAlignment,
    this.contentWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: outterBorderMargin,
      padding: outterBorderPadding ?? EdgeInsets.all(2),
      decoration: BoxDecoration(
        borderRadius: outerBorderRadius,
        color: outterBorderSingleColor,
        gradient: outterBorderSingleColor == null
            ? (outterBorderGradient ??
                  const LinearGradient(
                    colors: [Colors.yellow, Colors.deepPurple, Colors.green],
                  ))
            : null,
      ),
      child: Container(
        transformAlignment: contentTransformAlignment,
        foregroundDecoration: contentForegroundDecoration,
        transform: contentTransform,
        width: contentWidth ?? double.infinity,
        height: contentHeight ?? 200,
        constraints: contentConstraints,
        alignment: contentAlignment,
        padding: contentPadding ?? const EdgeInsets.all(20),
        margin: contentMargin,
        clipBehavior: contentDecorationClipBehavior,
        decoration:
            contentDecoration ??
            BoxDecoration(color: contentColor ?? Colors.white),
        child: child,
      ),
    );
  }
}
