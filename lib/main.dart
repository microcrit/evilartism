import 'package:arteffect/drawon/theme.dart';
import 'package:arteffect/drawon/widget/button.dart';
import 'package:arteffect/drawon/widget/ring_ui.dart';
import 'package:flutter/widgets.dart';

void main() {
  ThemedWidget.run<AEApp>(({ThemeImmutable? theme}){
    return AEApp(theme: theme);
  }, theme: Theme()
      .withRadiusAll(0)
      .withBgColor(const Color(0xFFFFFFFF))
      .withFgColor(const Color(0xFF000000))
      .withShadowColor(const Color(0x55000000))
      .withShadowAll(ShadowParameters(blurRadius: 0, offsetX: 2, offsetY: 2, color: const Color(0xFF000000)))
      .withPaddingAll(8)
      .withFontSizeAll(14)
      .build());
}

class AEApp extends ThemedWidget {
  AEApp({super.key, super.theme});

  @override
  ThemedWidget layout(BuildContext context, ThemeImmutable theme) {
    return ThemedRingUI(
      theme: theme,
      centeredChild: ThemedButton(theme: theme, child: const Text('Center')),
      constraints: const BoxConstraints.tightFor(width: 500, height: 500),
      children: [
        ThemedButton(theme: theme, child: const Text('Button 1')),
        ThemedButton(theme: theme, child: const Text('Button 2')),
        ThemedButton(theme: theme, child: const Text('Button 3')),
        ThemedButton(theme: theme, child: const Text('Button 4')),
        ThemedButton(theme: theme, child: const Text('Button 5')),
        ThemedButton(theme: theme, child: const Text('Button 6')),
        ThemedButton(theme: theme, child: const Text('Button 7')),
        ThemedButton(theme: theme, child: const Text('Button 8')),
      ],
    );
  }
}