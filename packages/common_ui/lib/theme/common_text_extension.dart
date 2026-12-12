import 'package:material_ui/material_ui.dart';

class CommonTextExtension extends ThemeExtension<CommonTextExtension> {
  final TextStyle display;
  final TextStyle title;
  final TextStyle heading;
  final TextStyle body1;
  final TextStyle body2;
  final TextStyle button;
  final TextStyle caption1;
  final TextStyle caption2;

  const CommonTextExtension({
    required this.display,
    required this.title,
    required this.heading,
    required this.body1,
    required this.body2,
    required this.button,
    required this.caption1,
    required this.caption2,
  });

  @override
  CommonTextExtension copyWith({
    TextStyle? display,
    TextStyle? title,
    TextStyle? heading,
    TextStyle? body1,
    TextStyle? body2,
    TextStyle? button,
    TextStyle? caption1,
    TextStyle? caption2,
  }) {
    return CommonTextExtension(
      display: display ?? this.display,
      title: title ?? this.title,
      heading: heading ?? this.heading,
      body1: body1 ?? this.body1,
      body2: body2 ?? this.body2,
      button: button ?? this.button,
      caption1: caption1 ?? this.caption1,
      caption2: caption2 ?? this.caption2,
    );
  }

  @override
  CommonTextExtension lerp(
      covariant ThemeExtension<CommonTextExtension>? other, double t) {
    if (other is! CommonTextExtension) return this;
    return CommonTextExtension(
      display: TextStyle.lerp(display, other.display, t)!,
      title: TextStyle.lerp(title, other.title, t)!,
      heading: TextStyle.lerp(heading, other.heading, t)!,
      body1: TextStyle.lerp(body1, other.body1, t)!,
      body2: TextStyle.lerp(body2, other.body2, t)!,
      button: TextStyle.lerp(button, other.button, t)!,
      caption1: TextStyle.lerp(caption1, other.caption1, t)!,
      caption2: TextStyle.lerp(caption2, other.caption2, t)!,
    );
  }
}
