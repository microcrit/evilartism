import 'dart:ui';

import 'package:arteffect/drawon/widget/ring_ui.dart';
import 'package:flutter/widgets.dart';

enum ColorType {
  background,
  foreground,
  primary,
  secondary,
  error,
  border,
  shadow,
}

enum Layer { none, small, medium, large }

class ShadowParameters {
  final double blurRadius;
  final double offsetX;
  final double offsetY;
  final Color color;

  const ShadowParameters({
    required this.blurRadius,
    required this.offsetX,
    required this.offsetY,
    required this.color,
  });
}

class Theme {
  Map<ColorType, Color> colors = {};
  Map<Layer, int> borderRadii = {};
  Map<Layer, int> paddings = {};
  Map<Layer, int> margins = {};
  Map<Layer, ShadowParameters> shadows = {};
  Map<Layer, int> fontSizes = {};

  Theme();

  Theme withColor(ColorType type, Color color) {
    colors[type] = color;
    return this;
  }

  Theme withBgColor(Color color) {
    colors[ColorType.background] = color;
    colors[ColorType.primary] = color;
    colors[ColorType.secondary] = color;
    colors[ColorType.error] = color;
    return this;
  }

  Theme withShadowColor(Color color) {
    colors[ColorType.shadow] = color;
    colors[ColorType.border] = color;
    return this;
  }

  Theme withFgColor(Color color) {
    colors[ColorType.foreground] = color;
    return this;
  }

  Theme withRadius(Layer layer, int radius) {
    borderRadii[layer] = radius;
    return this;
  }

  Theme withRadiusAll(int radius) {
    for (var layer in Layer.values) {
      borderRadii[layer] = radius;
    }
    return this;
  }

  Theme withPadding(Layer layer, int padding) {
    paddings[layer] = padding;
    return this;
  }

  Theme withPaddingAll(int padding) {
    for (var layer in Layer.values) {
      paddings[layer] = padding;
    }
    return this;
  }

  Theme withMargin(Layer layer, int margin) {
    margins[layer] = margin;
    return this;
  }

  Theme withMarginAll(int margin) {
    for (var layer in Layer.values) {
      margins[layer] = margin;
    }
    return this;
  }

  Theme withShadow(Layer layer, ShadowParameters shadow) {
    shadows[layer] = shadow;
    return this;
  }

  Theme withShadowAll(ShadowParameters shadow) {
    for (var layer in Layer.values) {
      shadows[layer] = shadow;
    }
    return this;
  }

  Theme withFontSize(Layer layer, int fontSize) {
    fontSizes[layer] = fontSize;
    return this;
  }

  Theme withFontSizeAll(int fontSize) {
    for (var layer in Layer.values) {
      fontSizes[layer] = fontSize;
    }
    return this;
  }

  Color getColor(ColorType type) => colors[type]!;
  int getRadius(Layer layer) => borderRadii[layer]!;
  int getPadding(Layer layer) => paddings[layer]!;
  int getMargin(Layer layer) => margins[layer]!;
  ShadowParameters getShadow(Layer layer) => shadows[layer]!;
  int getFontSize(Layer layer) => fontSizes[layer]!;

  ThemeImmutable build() {
    return ThemeImmutable(
      colors: Map.from(colors),
      borderRadii: Map.from(borderRadii),
      paddings: Map.from(paddings),
      margins: Map.from(margins),
      shadows: Map.from(shadows),
      fontSizes: Map.from(fontSizes),
    );
  }

  static Theme fromImmutable(ThemeImmutable immutable) {
    return Theme()
      ..colors = Map.from(immutable.colors)
      ..borderRadii = Map.from(immutable.borderRadii)
      ..paddings = Map.from(immutable.paddings)
      ..margins = Map.from(immutable.margins)
      ..shadows = Map.from(immutable.shadows)
      ..fontSizes = Map.from(immutable.fontSizes);
  }
}

class ThemeImmutable {
  final Map<ColorType, Color> colors;
  final Map<Layer, int> borderRadii;
  final Map<Layer, int> paddings;
  final Map<Layer, int> margins;
  final Map<Layer, ShadowParameters> shadows;
  final Map<Layer, int> fontSizes;

  const ThemeImmutable({
    this.colors = const {
      ColorType.background: Color(0xFFFFFFFF),
      ColorType.foreground: Color(0xFF000000),
      ColorType.primary: Color(0xFF6200EE),
      ColorType.secondary: Color(0xFF03DAC6),
      ColorType.error: Color(0xFFB00020),
      ColorType.border: Color(0xFFBDBDBD),
      ColorType.shadow: Color(0x55000000),
    },
    this.paddings = const {
      Layer.none: 0,
      Layer.small: 4,
      Layer.medium: 8,
      Layer.large: 16,
    },
    this.margins = const {
      Layer.none: 0,
      Layer.small: 4,
      Layer.medium: 8,
      Layer.large: 16,
    },
    this.shadows = const {
      Layer.none: ShadowParameters(
        blurRadius: 0,
        offsetX: 0,
        offsetY: 0,
        color: Color(0x00000000),
      ),
      Layer.small: ShadowParameters(
        blurRadius: 4,
        offsetX: 0,
        offsetY: 2,
        color: Color(0x22000000),
      ),
      Layer.medium: ShadowParameters(
        blurRadius: 8,
        offsetX: 0,
        offsetY: 4,
        color: Color(0x33000000),
      ),
      Layer.large: ShadowParameters(
        blurRadius: 16,
        offsetX: 0,
        offsetY: 8,
        color: Color(0x44000000),
      ),
    },
    this.borderRadii = const {
      Layer.none: 0,
      Layer.small: 4,
      Layer.medium: 8,
      Layer.large: 16,
    },
    this.fontSizes = const {
      Layer.none: 12,
      Layer.small: 14,
      Layer.medium: 16,
      Layer.large: 20,
    },
  });

  Color getColor(ColorType type) => colors[type]!;
  int getRadius(Layer layer) => borderRadii[layer]!;
  int getPadding(Layer layer) => paddings[layer]!;
  int getMargin(Layer layer) => margins[layer]!;
  ShadowParameters getShadow(Layer layer) => shadows[layer]!;
}

abstract class ThemedWidget extends StatelessWidget {
  final ThemeImmutable theme;

  const ThemedWidget({super.key, ThemeImmutable? theme})
    : theme = theme ?? const ThemeImmutable();

  Widget layout(BuildContext context, ThemeImmutable theme);

  Widget layoutGenConstrained(
    BuildContext context,
    ThemeImmutable theme, {
    Vector2? position,
    BoxConstraints? constraints,
  }) {
    final double? width = (constraints != null && constraints.hasBoundedWidth)
        ? constraints.maxWidth
        : null;
    final double? height = (constraints != null && constraints.hasBoundedHeight)
        ? constraints.maxHeight
        : null;

    return SizedBox(
      width: width,
      height: height,
      child: layout(context, theme),
    );
  }

  @override
  Widget build(BuildContext context) {
    return layout(context, theme);
  }

  static void run<T extends ThemedWidget>(
    T Function({ThemeImmutable? theme}) builder, {
    ThemeImmutable? theme,
  }) {
    final app = builder(theme: theme);
    runApp(app);
  }
}
