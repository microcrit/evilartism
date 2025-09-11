import 'dart:math' as Math;

import 'package:arteffect/drawon/theme.dart';
import 'package:arteffect/drawon/widget/button.dart';
import 'package:flutter/widgets.dart';

class Vector2 {
  final double x;
  final double y;

  const Vector2(this.x, this.y);
}

class RingLayout extends ThemedWidget {
  final List<ThemedWidget> children;
  final ThemedWidget centeredChild;
  final int rotationOffset;
  final BoxConstraints constraints;
  final Vector2 center;

  const RingLayout({
    super.key,
    required ThemeImmutable theme,
    required this.children,
    required this.centeredChild,
    required this.constraints,
    required this.center,
    this.rotationOffset = 0,
  }) : super(theme: theme);

  @override
  Widget layout(BuildContext context, ThemeImmutable theme) {
    if (children.isEmpty) {
      return const SizedBox.shrink();
    }

    final angleStep = 360.0 / children.length;

    final double availableWidth = constraints.hasBoundedWidth
        ? constraints.maxWidth
        : 300.0;
    final double availableHeight = constraints.hasBoundedHeight
        ? constraints.maxHeight
        : 300.0;
    final double minDim = Math.min(availableWidth, availableHeight);

    final double childSide = Math.max(32.0, Math.min(120.0, minDim * 0.18));

    final double radius = Math.max(
      0.0,
      (minDim / 2.0) - (childSide / 2.0) - 8.0,
    );

    final List<Widget> positionedChildren = <Widget>[];
    for (int i = 0; i < children.length; i++) {
      final angle = (i * angleStep + rotationOffset) * (Math.pi / 180.0);
      final double x = center.x + radius * Math.cos(angle);
      final double y = center.y + radius * Math.sin(angle);

      final child = children[i];

      positionedChildren.add(
        Positioned(
          left: x - childSide / 2.0,
          top: y - childSide / 2.0,
          child: child.layoutGenConstrained(
            context,
            theme,
            constraints: BoxConstraints.tightFor(
              width: childSide,
              height: childSide,
            ),
          ),
        ),
      );
    }

    positionedChildren.add(
      Positioned(
        left: center.x - childSide / 2.0,
        top: center.y - childSide / 2.0,
        child: centeredChild.layoutGenConstrained(
          context,
          theme,
          constraints: BoxConstraints.tightFor(
            width: childSide,
            height: childSide,
          ),
        ),
      ),
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: SizedBox(
        width: constraints.hasBoundedWidth ? constraints.maxWidth : null,
        height: constraints.hasBoundedHeight ? constraints.maxHeight : null,
        child: Stack(children: positionedChildren),
      ),
    );
  }

  BoxConstraints scaleToChildren() {
    double minX = double.infinity;
    double minY = double.infinity;
    double maxX = double.negativeInfinity;
    double maxY = double.negativeInfinity;

    for (var child in children) {
      final renderBox = child.key != null
          ? (child.key as GlobalKey).currentContext?.findRenderObject()
                as RenderBox?
          : null;
      if (renderBox != null) {
        final position = renderBox.localToGlobal(Offset.zero);
        final size = renderBox.size;

        minX = Math.min(minX, position.dx);
        minY = Math.min(minY, position.dy);
        maxX = Math.max(maxX, position.dx + size.width);
        maxY = Math.max(maxY, position.dy + size.height);
      }
    }

    return BoxConstraints(
      minWidth: maxX - minX,
      minHeight: maxY - minY,
      maxWidth: maxX - minX,
      maxHeight: maxY - minY,
    );
  }
}

class ThemedRingUI extends ThemedWidget {
  final List<Widget> children;
  final Widget centeredChild;
  final int rotationOffset;
  final BoxConstraints constraints;

  const ThemedRingUI({
    super.key,
    required super.theme,
    this.constraints = const BoxConstraints(
      minWidth: 300,
      minHeight: 300,
      maxWidth: 300,
      maxHeight: 300,
    ),
    required this.children,
    required this.centeredChild,
    this.rotationOffset = 0,
  });

  @override
  Widget layout(BuildContext context, ThemeImmutable theme) {
    final double? width = constraints.hasBoundedWidth
        ? constraints.maxWidth
        : 300;
    final double? height = constraints.hasBoundedHeight
        ? constraints.maxHeight
        : 300;

    return Center(
      child: Container(
        width: width,
        height: height,
        padding: EdgeInsets.all(theme.getPadding(Layer.medium).toDouble()),
        child: RingLayout(
          theme: theme,
          centeredChild: ThemedButton(theme: theme, child: centeredChild),
          constraints: BoxConstraints.tightFor(width: width, height: height),
          center: Vector2((width ?? 300) / 2, (height ?? 300) / 2),
          rotationOffset: rotationOffset,
          children: children
              .map((child) => ThemedButton(theme: theme, child: child))
              .toList(),
        ),
      ),
    );
  }
}
