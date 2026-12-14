import 'package:material_ui/material_ui.dart';
import 'common_type_tokens.dart';

class CommonTypography {
  CommonTypography._();

  static final TextStyle display = TextStyle(
    fontFamily: CommonFontFamily.heading,
    fontSize: CommonFontSize.display,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: CommonFontWeight.display,
    height: CommonLineHeight.display / CommonFontSize.display,
  );

  static TextStyle title = TextStyle(
    fontFamily: CommonFontFamily.heading,
    fontSize: CommonFontSize.title,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: CommonFontWeight.title,
    height: CommonLineHeight.title / CommonFontSize.title,
  );

  static TextStyle heading = TextStyle(
    fontFamily: CommonFontFamily.heading,
    fontSize: CommonFontSize.heading,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: CommonFontWeight.heading,
    height: CommonLineHeight.heading / CommonFontSize.heading,
  );

  static TextStyle body1 = TextStyle(
    fontFamily: CommonFontFamily.body,
    fontSize: CommonFontSize.body1,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: CommonFontWeight.body1,
    height: CommonLineHeight.body1 / CommonFontSize.body1,
  );

  static TextStyle body2 = TextStyle(
    fontFamily: CommonFontFamily.body,
    fontSize: CommonFontSize.body2,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: CommonFontWeight.body2,
    height: CommonLineHeight.body2 / CommonFontSize.body2,
  );

  static TextStyle button = TextStyle(
    fontFamily: CommonFontFamily.body,
    fontSize: CommonFontSize.button,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: CommonFontWeight.button,
    height: CommonLineHeight.button / CommonFontSize.button,
  );

  static TextStyle caption1 = TextStyle(
    fontFamily: CommonFontFamily.body,
    fontSize: CommonFontSize.caption1,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: CommonFontWeight.caption1,
    height: CommonLineHeight.caption1 / CommonFontSize.caption1,
  );

  static TextStyle caption2 = TextStyle(
    fontFamily: CommonFontFamily.body,
    fontSize: CommonFontSize.caption2,
    decoration: TextDecoration.none,
    fontStyle: FontStyle.normal,
    fontWeight: CommonFontWeight.caption2,
    height: CommonLineHeight.caption2 / CommonFontSize.caption2,
  );
}
