import 'package:arteffect/drawon/theme.dart';
import 'package:flutter/widgets.dart';

class ThemedBoxShadow extends BoxShadow {
  const ThemedBoxShadow({
    required super.blurRadius,
    required super.offset,
    required super.color,
  });

  factory ThemedBoxShadow.fromTheme(Theme theme, Layer layer) {
    final shadowParams = theme.getShadow(layer);
    return ThemedBoxShadow(
      blurRadius: shadowParams.blurRadius,
      offset: Offset(shadowParams.offsetX, shadowParams.offsetY),
      color: shadowParams.color,
    );
  }
}

class ThemedButton extends ThemedWidget {
  final Widget child;

  ThemedButton({super.key, required super.theme, required this.child});

  @override
  Widget layout(BuildContext context, ThemeImmutable theme) {
    return Container(
      padding: EdgeInsets.all(theme.getPadding(Layer.medium).toDouble()),
      decoration: BoxDecoration(
        color: theme.getColor(ColorType.primary),
        borderRadius: BorderRadius.circular(
          theme.getRadius(Layer.medium).toDouble(),
        ),
        boxShadow: [
          ThemedBoxShadow.fromTheme(Theme.fromImmutable(theme), Layer.medium),
        ],
      ),
      child: Center(child: child),
    );
  }
}
