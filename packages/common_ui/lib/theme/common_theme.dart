import 'package:common_ui/common_ui.dart';
import 'package:material_ui/material_ui.dart';

class CommonTheme with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  set themeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  static const _lightColors = CommonColorsExtension(
    background: CommonPalette.backgroundLight,
    surface: CommonPalette.surfaceLight,
    surfaceStrong: CommonPalette.surfaceStrongLight,
    surfaceSoft: CommonPalette.surfaceSoftLight,
    surface0: CommonPalette.surface0Light,
    foreground: CommonPalette.foregroundLight,
    foregroundMuted: CommonPalette.foregroundMutedLight,
    foregroundSubtle: CommonPalette.foregroundSubtleLight,
    primary: CommonPalette.primaryLight,
    primaryStrong: CommonPalette.primaryStrongLight,
    primarySoft: CommonPalette.primarySoftLight,
    onPrimary: CommonPalette.onPrimaryLight,
    onPrimarySoft: CommonPalette.onPrimarySoftLight,
    focusRing: CommonPalette.focusRingLight,
    border: CommonPalette.borderLight,
    borderSubtle: CommonPalette.borderSubtleLight,
    borderStrong: CommonPalette.borderStrongLight,
    disabledBg: CommonPalette.disabledBgLight,
    disabledFg: CommonPalette.disabledFgLight,
    disabledBorder: CommonPalette.disabledBorderLight,
    error: CommonPalette.errorLight,
    onError: CommonPalette.onErrorLight,
    warning: CommonPalette.warningLight,
    onWarning: CommonPalette.onWarningLight,
    success: CommonPalette.successLight,
    onSuccess: CommonPalette.onSuccessLight,
    successSoft: CommonPalette.successSoftLight,
    onSuccessSoft: CommonPalette.onSuccessSoftLight,
    textPrimary: CommonPalette.textPrimaryLight,
    textSecondary: CommonPalette.textSecondaryLight,
  );

  static const _darkColors = CommonColorsExtension(
    background: CommonPalette.backgroundDark,
    surface: CommonPalette.surfaceDark,
    surfaceStrong: CommonPalette.surfaceStrongDark,
    surfaceSoft: CommonPalette.surfaceSoftDark,
    surface0: CommonPalette.surface0Dark,
    foreground: CommonPalette.foregroundDark,
    foregroundMuted: CommonPalette.foregroundMutedDark,
    foregroundSubtle: CommonPalette.foregroundSubtleDark,
    primary: CommonPalette.primaryDark,
    primaryStrong: CommonPalette.primaryStrongDark,
    primarySoft: CommonPalette.primarySoftDark,
    onPrimary: CommonPalette.onPrimaryDark,
    onPrimarySoft: CommonPalette.onPrimarySoftDark,
    focusRing: CommonPalette.focusRingDark,
    border: CommonPalette.borderDark,
    borderSubtle: CommonPalette.borderSubtleDark,
    borderStrong: CommonPalette.borderStrongDark,
    disabledBg: CommonPalette.disabledBgDark,
    disabledFg: CommonPalette.disabledFgDark,
    disabledBorder: CommonPalette.disabledBorderDark,
    error: CommonPalette.errorDark,
    onError: CommonPalette.onErrorDark,
    warning: CommonPalette.warningDark,
    onWarning: CommonPalette.onWarningDark,
    success: CommonPalette.successDark,
    onSuccess: CommonPalette.onSuccessDark,
    successSoft: CommonPalette.successSoftDark,
    onSuccessSoft: CommonPalette.onSuccessSoftDark,
    textPrimary: CommonPalette.textPrimaryDark,
    textSecondary: CommonPalette.textSecondaryDark,
  );

  static final _textTheme = CommonTextExtension(
    display: CommonTypography.display,
    title: CommonTypography.title,
    heading: CommonTypography.heading,
    body1: CommonTypography.body1,
    body2: CommonTypography.body2,
    button: CommonTypography.button,
    caption1: CommonTypography.caption1,
    caption2: CommonTypography.caption2,
  );

  // ── Light ThemeData ──────────────────────────────────────────────────

  static final light = ThemeData.light().copyWith(
    primaryColor: _lightColors.primary,
    scaffoldBackgroundColor: _lightColors.background,
    canvasColor: _lightColors.background,
    cardColor: _lightColors.surface,
    dividerColor: _lightColors.borderSubtle,
    disabledColor: _lightColors.disabledFg,
    focusColor: _lightColors.focusRing,
    hintColor: _lightColors.foregroundSubtle,
    hoverColor: _lightColors.surfaceSoft,
    splashColor: _lightColors.primarySoft,
    highlightColor: _lightColors.primarySoft,
    unselectedWidgetColor: _lightColors.foregroundSubtle,
    colorScheme: ColorScheme.light(
      primary: _lightColors.primary,
      onPrimary: _lightColors.onPrimary,
      primaryContainer: _lightColors.primarySoft,
      onPrimaryContainer: _lightColors.onPrimarySoft,
      secondary: _lightColors.primarySoft,
      onSecondary: _lightColors.onPrimarySoft,
      secondaryContainer: _lightColors.surfaceSoft,
      onSecondaryContainer: _lightColors.foreground,
      surface: _lightColors.background,
      onSurface: _lightColors.foreground,
      surfaceContainerHighest: _lightColors.surfaceStrong,
      surfaceContainerHigh: _lightColors.surface,
      surfaceContainer: _lightColors.surfaceSoft,
      surfaceContainerLow: _lightColors.background,
      surfaceContainerLowest: _lightColors.background,
      error: _lightColors.error,
      onError: _lightColors.onError,
      errorContainer: _lightColors.error,
      onErrorContainer: _lightColors.onError,
      outline: _lightColors.border,
      outlineVariant: _lightColors.borderSubtle,
    ),
    textTheme: ThemeData.light().textTheme.apply(
          fontFamily: CommonFontFamily.body,
          bodyColor: _lightColors.textPrimary,
          displayColor: _lightColors.textPrimary,
        ),
    primaryTextTheme: ThemeData.light().primaryTextTheme.apply(
          fontFamily: CommonFontFamily.heading,
          bodyColor: _lightColors.onPrimary,
          displayColor: _lightColors.onPrimary,
        ),
    iconTheme: IconThemeData(color: _lightColors.foreground),
    primaryIconTheme: IconThemeData(color: _lightColors.onPrimary),
    appBarTheme: AppBarTheme(
      backgroundColor: _lightColors.background,
      foregroundColor: _lightColors.foreground,
      surfaceTintColor: Colors.transparent,
      iconTheme: IconThemeData(color: _lightColors.foreground),
      actionsIconTheme: IconThemeData(color: _lightColors.foreground),
      titleTextStyle: CommonTypography.title.copyWith(
        color: _lightColors.textPrimary,
      ),
    ),
    bottomAppBarTheme: BottomAppBarThemeData(
      color: _lightColors.background,
      surfaceTintColor: Colors.transparent,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: _lightColors.background,
      selectedItemColor: _lightColors.primary,
      unselectedItemColor: _lightColors.foregroundMuted,
      selectedLabelStyle: CommonTypography.caption2.copyWith(
        color: _lightColors.primary,
      ),
      unselectedLabelStyle: CommonTypography.caption2.copyWith(
        color: _lightColors.foregroundMuted,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: _lightColors.background,
      indicatorColor: _lightColors.primary,
      surfaceTintColor: Colors.transparent,
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return IconThemeData(color: _lightColors.primary);
        }
        return IconThemeData(color: _lightColors.foregroundMuted);
      }),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return CommonTypography.caption1.copyWith(
            color: _lightColors.primary,
          );
        }
        return CommonTypography.caption1.copyWith(
          color: _lightColors.foregroundMuted,
        );
      }),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: _lightColors.primary,
      unselectedLabelColor: _lightColors.foregroundMuted,
      indicatorColor: _lightColors.primary,
      labelStyle: CommonTypography.body2,
      unselectedLabelStyle: CommonTypography.body1,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: _lightColors.background,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: CommonTypography.heading.copyWith(
        color: _lightColors.textPrimary,
      ),
      contentTextStyle: CommonTypography.body1.copyWith(
        color: _lightColors.textPrimary,
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: _lightColors.background,
      surfaceTintColor: Colors.transparent,
      dragHandleColor: _lightColors.borderStrong,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: _lightColors.foreground,
      contentTextStyle: CommonTypography.body1.copyWith(
        color: _lightColors.background,
      ),
      actionTextColor: _lightColors.primarySoft,
    ),
    cardTheme: CardThemeData(
      color: _lightColors.surface,
      surfaceTintColor: Colors.transparent,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: _lightColors.surfaceSoft,
      disabledColor: _lightColors.disabledBg,
      selectedColor: _lightColors.primarySoft,
      labelStyle: CommonTypography.caption1.copyWith(
        color: _lightColors.textPrimary,
      ),
      secondaryLabelStyle: CommonTypography.caption1.copyWith(
        color: _lightColors.onPrimary,
      ),
      surfaceTintColor: Colors.transparent,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return _lightColors.disabledBg;
          }
          return _lightColors.primary;
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return _lightColors.disabledFg;
          }
          return _lightColors.onPrimary;
        }),
        textStyle: WidgetStatePropertyAll(CommonTypography.button),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return _lightColors.disabledFg;
          }
          return _lightColors.primary;
        }),
        side: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return BorderSide(color: _lightColors.disabledBorder);
          }
          return BorderSide(color: _lightColors.border);
        }),
        textStyle: WidgetStatePropertyAll(CommonTypography.button),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return _lightColors.disabledFg;
          }
          return _lightColors.primary;
        }),
        textStyle: WidgetStatePropertyAll(CommonTypography.button),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return _lightColors.disabledBg;
          }
          return _lightColors.primary;
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return _lightColors.disabledFg;
          }
          return _lightColors.onPrimary;
        }),
      ),
    ),
    toggleButtonsTheme: ToggleButtonsThemeData(
      color: _lightColors.foreground,
      selectedColor: _lightColors.onPrimary,
      fillColor: _lightColors.primary,
      disabledColor: _lightColors.disabledFg,
      borderColor: _lightColors.border,
      selectedBorderColor: _lightColors.primary,
      disabledBorderColor: _lightColors.disabledBorder,
      textStyle: CommonTypography.button,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return _lightColors.onPrimary;
        }
        return _lightColors.foregroundSubtle;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return _lightColors.primary;
        }
        return _lightColors.surfaceStrong;
      }),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return _lightColors.primary;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStatePropertyAll(_lightColors.onPrimary),
      side: BorderSide(color: _lightColors.border),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return _lightColors.primary;
        }
        return _lightColors.border;
      }),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: CommonTypography.body1.copyWith(
        color: _lightColors.foregroundSubtle,
      ),
      labelStyle: CommonTypography.caption1.copyWith(
        color: _lightColors.foregroundMuted,
      ),
      floatingLabelStyle: CommonTypography.caption1.copyWith(
        color: _lightColors.primary,
      ),
      helperStyle: CommonTypography.caption1.copyWith(
        color: _lightColors.foregroundMuted,
      ),
      errorStyle: CommonTypography.caption1.copyWith(
        color: _lightColors.error,
      ),
      prefixStyle: CommonTypography.body1.copyWith(
        color: _lightColors.foreground,
      ),
      suffixStyle: CommonTypography.body1.copyWith(
        color: _lightColors.foregroundMuted,
      ),
      fillColor: _lightColors.surfaceSoft,
      focusColor: _lightColors.primary,
      hoverColor: _lightColors.surfaceSoft,
      iconColor: _lightColors.foregroundMuted,
      prefixIconColor: _lightColors.foregroundMuted,
      suffixIconColor: _lightColors.foregroundMuted,
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _lightColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _lightColors.focusRing, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _lightColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _lightColors.error, width: 2),
      ),
      disabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _lightColors.disabledBorder),
      ),
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: _lightColors.primary,
      selectionColor: _lightColors.primarySoft,
      selectionHandleColor: _lightColors.primary,
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: _lightColors.background,
      surfaceTintColor: Colors.transparent,
      textStyle: CommonTypography.body1.copyWith(
        color: _lightColors.textPrimary,
      ),
    ),
    menuTheme: MenuThemeData(
      style: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(_lightColors.background),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
    ),
    dropdownMenuTheme: DropdownMenuThemeData(
      textStyle: CommonTypography.body1.copyWith(
        color: _lightColors.textPrimary,
      ),
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(color: _lightColors.foreground),
      textStyle: CommonTypography.caption2.copyWith(
        color: _lightColors.background,
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: _lightColors.primary,
      linearTrackColor: _lightColors.surfaceStrong,
      circularTrackColor: _lightColors.surfaceStrong,
    ),
    badgeTheme: BadgeThemeData(
      backgroundColor: _lightColors.error,
      textColor: _lightColors.onError,
      textStyle: CommonTypography.caption2,
    ),
    bannerTheme: MaterialBannerThemeData(
      backgroundColor: _lightColors.surfaceSoft,
      contentTextStyle: CommonTypography.body1.copyWith(
        color: _lightColors.textPrimary,
      ),
    ),
    dividerTheme: DividerThemeData(
      color: _lightColors.borderSubtle,
    ),
    listTileTheme: ListTileThemeData(
      textColor: _lightColors.textPrimary,
      iconColor: _lightColors.foregroundMuted,
      selectedColor: _lightColors.primary,
      selectedTileColor: _lightColors.primarySoft,
      titleTextStyle: CommonTypography.body1.copyWith(
        color: _lightColors.textPrimary,
      ),
      subtitleTextStyle: CommonTypography.caption1.copyWith(
        color: _lightColors.textSecondary,
      ),
      leadingAndTrailingTextStyle: CommonTypography.caption1.copyWith(
        color: _lightColors.textSecondary,
      ),
    ),
    expansionTileTheme: ExpansionTileThemeData(
      textColor: _lightColors.primary,
      collapsedTextColor: _lightColors.textPrimary,
      iconColor: _lightColors.primary,
      collapsedIconColor: _lightColors.foregroundMuted,
      backgroundColor: _lightColors.surfaceSoft,
      collapsedBackgroundColor: Colors.transparent,
    ),
    searchBarTheme: SearchBarThemeData(
      backgroundColor: WidgetStatePropertyAll(_lightColors.surfaceSoft),
      surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
      textStyle: WidgetStatePropertyAll(CommonTypography.body1.copyWith(
        color: _lightColors.textPrimary,
      )),
      hintStyle: WidgetStatePropertyAll(CommonTypography.body1.copyWith(
        color: _lightColors.foregroundSubtle,
      )),
    ),
    searchViewTheme: SearchViewThemeData(
      backgroundColor: _lightColors.background,
      surfaceTintColor: Colors.transparent,
      headerTextStyle: CommonTypography.body1.copyWith(
        color: _lightColors.textPrimary,
      ),
      headerHintStyle: CommonTypography.body1.copyWith(
        color: _lightColors.foregroundSubtle,
      ),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _lightColors.primary;
          }
          return Colors.transparent;
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _lightColors.onPrimary;
          }
          return _lightColors.foreground;
        }),
        textStyle: WidgetStatePropertyAll(CommonTypography.button),
      ),
    ),
    extensions: [_lightColors, _textTheme],
  );

  // ── Dark ThemeData ───────────────────────────────────────────────────

  static final dark = ThemeData.dark().copyWith(
    primaryColor: _darkColors.primary,
    scaffoldBackgroundColor: _darkColors.background,
    canvasColor: _darkColors.background,
    cardColor: _darkColors.surface,
    dividerColor: _darkColors.borderSubtle,
    disabledColor: _darkColors.disabledFg,
    focusColor: _darkColors.focusRing,
    hintColor: _darkColors.foregroundSubtle,
    hoverColor: _darkColors.surfaceSoft,
    splashColor: _darkColors.primarySoft,
    highlightColor: _darkColors.primarySoft,
    unselectedWidgetColor: _darkColors.foregroundSubtle,
    colorScheme: ColorScheme.dark(
      primary: _darkColors.primary,
      onPrimary: _darkColors.onPrimary,
      primaryContainer: _darkColors.primarySoft,
      onPrimaryContainer: _darkColors.onPrimarySoft,
      secondary: _darkColors.primarySoft,
      onSecondary: _darkColors.onPrimarySoft,
      secondaryContainer: _darkColors.surfaceSoft,
      onSecondaryContainer: _darkColors.foreground,
      surface: _darkColors.background,
      onSurface: _darkColors.foreground,
      surfaceContainerHighest: _darkColors.surfaceStrong,
      surfaceContainerHigh: _darkColors.surface,
      surfaceContainer: _darkColors.surfaceSoft,
      surfaceContainerLow: _darkColors.background,
      surfaceContainerLowest: _darkColors.background,
      error: _darkColors.error,
      onError: _darkColors.onError,
      errorContainer: _darkColors.error,
      onErrorContainer: _darkColors.onError,
      outline: _darkColors.border,
      outlineVariant: _darkColors.borderSubtle,
    ),
    textTheme: ThemeData.dark().textTheme.apply(
          fontFamily: CommonFontFamily.body,
          bodyColor: _darkColors.textPrimary,
          displayColor: _darkColors.textPrimary,
        ),
    primaryTextTheme: ThemeData.dark().primaryTextTheme.apply(
          fontFamily: CommonFontFamily.heading,
          bodyColor: _darkColors.onPrimary,
          displayColor: _darkColors.onPrimary,
        ),
    iconTheme: IconThemeData(color: _darkColors.foreground),
    primaryIconTheme: IconThemeData(color: _darkColors.onPrimary),
    appBarTheme: AppBarTheme(
      backgroundColor: _darkColors.background,
      foregroundColor: _darkColors.foreground,
      surfaceTintColor: Colors.transparent,
      iconTheme: IconThemeData(color: _darkColors.foreground),
      actionsIconTheme: IconThemeData(color: _darkColors.foreground),
      titleTextStyle: CommonTypography.title.copyWith(
        color: _darkColors.textPrimary,
      ),
    ),
    bottomAppBarTheme: BottomAppBarThemeData(
      color: _darkColors.background,
      surfaceTintColor: Colors.transparent,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: _darkColors.background,
      selectedItemColor: _darkColors.primary,
      unselectedItemColor: _darkColors.foregroundMuted,
      selectedLabelStyle: CommonTypography.caption2.copyWith(
        color: _darkColors.primary,
      ),
      unselectedLabelStyle: CommonTypography.caption2.copyWith(
        color: _darkColors.foregroundMuted,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: _darkColors.background,
      indicatorColor: _darkColors.primary,
      surfaceTintColor: Colors.transparent,
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return IconThemeData(color: _darkColors.primary);
        }
        return IconThemeData(color: _darkColors.foregroundMuted);
      }),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return CommonTypography.caption1.copyWith(
            color: _darkColors.primary,
          );
        }
        return CommonTypography.caption1.copyWith(
          color: _darkColors.foregroundMuted,
        );
      }),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: _darkColors.primary,
      unselectedLabelColor: _darkColors.foregroundMuted,
      indicatorColor: _darkColors.primary,
      labelStyle: CommonTypography.body2,
      unselectedLabelStyle: CommonTypography.body1,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: _darkColors.background,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: CommonTypography.heading.copyWith(
        color: _darkColors.textPrimary,
      ),
      contentTextStyle: CommonTypography.body1.copyWith(
        color: _darkColors.textPrimary,
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: _darkColors.background,
      surfaceTintColor: Colors.transparent,
      dragHandleColor: _darkColors.borderStrong,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: _darkColors.foreground,
      contentTextStyle: CommonTypography.body1.copyWith(
        color: _darkColors.background,
      ),
      actionTextColor: _darkColors.primarySoft,
    ),
    cardTheme: CardThemeData(
      color: _darkColors.surface,
      surfaceTintColor: Colors.transparent,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: _darkColors.surfaceSoft,
      disabledColor: _darkColors.disabledBg,
      selectedColor: _darkColors.primarySoft,
      labelStyle: CommonTypography.caption1.copyWith(
        color: _darkColors.textPrimary,
      ),
      secondaryLabelStyle: CommonTypography.caption1.copyWith(
        color: _darkColors.onPrimary,
      ),
      surfaceTintColor: Colors.transparent,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return _darkColors.disabledBg;
          }
          return _darkColors.primary;
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return _darkColors.disabledFg;
          }
          return _darkColors.onPrimary;
        }),
        textStyle: WidgetStatePropertyAll(CommonTypography.button),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return _darkColors.disabledFg;
          }
          return _darkColors.primary;
        }),
        side: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return BorderSide(color: _darkColors.disabledBorder);
          }
          return BorderSide(color: _darkColors.border);
        }),
        textStyle: WidgetStatePropertyAll(CommonTypography.button),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return _darkColors.disabledFg;
          }
          return _darkColors.primary;
        }),
        textStyle: WidgetStatePropertyAll(CommonTypography.button),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return _darkColors.disabledBg;
          }
          return _darkColors.primary;
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return _darkColors.disabledFg;
          }
          return _darkColors.onPrimary;
        }),
      ),
    ),
    toggleButtonsTheme: ToggleButtonsThemeData(
      color: _darkColors.foreground,
      selectedColor: _darkColors.onPrimary,
      fillColor: _darkColors.primary,
      disabledColor: _darkColors.disabledFg,
      borderColor: _darkColors.border,
      selectedBorderColor: _darkColors.primary,
      disabledBorderColor: _darkColors.disabledBorder,
      textStyle: CommonTypography.button,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return _darkColors.onPrimary;
        }
        return _darkColors.foregroundSubtle;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return _darkColors.primary;
        }
        return _darkColors.surfaceStrong;
      }),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return _darkColors.primary;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStatePropertyAll(_darkColors.onPrimary),
      side: BorderSide(color: _darkColors.border),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return _darkColors.primary;
        }
        return _darkColors.border;
      }),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: CommonTypography.body1.copyWith(
        color: _darkColors.foregroundSubtle,
      ),
      labelStyle: CommonTypography.caption1.copyWith(
        color: _darkColors.foregroundMuted,
      ),
      floatingLabelStyle: CommonTypography.caption1.copyWith(
        color: _darkColors.primary,
      ),
      helperStyle: CommonTypography.caption1.copyWith(
        color: _darkColors.foregroundMuted,
      ),
      errorStyle: CommonTypography.caption1.copyWith(
        color: _darkColors.error,
      ),
      prefixStyle: CommonTypography.body1.copyWith(
        color: _darkColors.foreground,
      ),
      suffixStyle: CommonTypography.body1.copyWith(
        color: _darkColors.foregroundMuted,
      ),
      fillColor: _darkColors.surfaceSoft,
      focusColor: _darkColors.primary,
      hoverColor: _darkColors.surfaceSoft,
      iconColor: _darkColors.foregroundMuted,
      prefixIconColor: _darkColors.foregroundMuted,
      suffixIconColor: _darkColors.foregroundMuted,
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _darkColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _darkColors.focusRing, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _darkColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _darkColors.error, width: 2),
      ),
      disabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _darkColors.disabledBorder),
      ),
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: _darkColors.primary,
      selectionColor: _darkColors.primarySoft,
      selectionHandleColor: _darkColors.primary,
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: _darkColors.background,
      surfaceTintColor: Colors.transparent,
      textStyle: CommonTypography.body1.copyWith(
        color: _darkColors.textPrimary,
      ),
    ),
    menuTheme: MenuThemeData(
      style: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(_darkColors.background),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
    ),
    dropdownMenuTheme: DropdownMenuThemeData(
      textStyle: CommonTypography.body1.copyWith(
        color: _darkColors.textPrimary,
      ),
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(color: _darkColors.foreground),
      textStyle: CommonTypography.caption2.copyWith(
        color: _darkColors.background,
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: _darkColors.primary,
      linearTrackColor: _darkColors.surfaceStrong,
      circularTrackColor: _darkColors.surfaceStrong,
    ),
    badgeTheme: BadgeThemeData(
      backgroundColor: _darkColors.error,
      textColor: _darkColors.onError,
      textStyle: CommonTypography.caption2,
    ),
    bannerTheme: MaterialBannerThemeData(
      backgroundColor: _darkColors.surfaceSoft,
      contentTextStyle: CommonTypography.body1.copyWith(
        color: _darkColors.textPrimary,
      ),
    ),
    dividerTheme: DividerThemeData(
      color: _darkColors.borderSubtle,
    ),
    listTileTheme: ListTileThemeData(
      textColor: _darkColors.textPrimary,
      iconColor: _darkColors.foregroundMuted,
      selectedColor: _darkColors.primary,
      selectedTileColor: _darkColors.primarySoft,
      titleTextStyle: CommonTypography.body1.copyWith(
        color: _darkColors.textPrimary,
      ),
      subtitleTextStyle: CommonTypography.caption1.copyWith(
        color: _darkColors.textSecondary,
      ),
      leadingAndTrailingTextStyle: CommonTypography.caption1.copyWith(
        color: _darkColors.textSecondary,
      ),
    ),
    expansionTileTheme: ExpansionTileThemeData(
      textColor: _darkColors.primary,
      collapsedTextColor: _darkColors.textPrimary,
      iconColor: _darkColors.primary,
      collapsedIconColor: _darkColors.foregroundMuted,
      backgroundColor: _darkColors.surfaceSoft,
      collapsedBackgroundColor: Colors.transparent,
    ),
    searchBarTheme: SearchBarThemeData(
      backgroundColor: WidgetStatePropertyAll(_darkColors.surfaceSoft),
      surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
      textStyle: WidgetStatePropertyAll(CommonTypography.body1.copyWith(
        color: _darkColors.textPrimary,
      )),
      hintStyle: WidgetStatePropertyAll(CommonTypography.body1.copyWith(
        color: _darkColors.foregroundSubtle,
      )),
    ),
    searchViewTheme: SearchViewThemeData(
      backgroundColor: _darkColors.background,
      surfaceTintColor: Colors.transparent,
      headerTextStyle: CommonTypography.body1.copyWith(
        color: _darkColors.textPrimary,
      ),
      headerHintStyle: CommonTypography.body1.copyWith(
        color: _darkColors.foregroundSubtle,
      ),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _darkColors.primary;
          }
          return Colors.transparent;
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _darkColors.onPrimary;
          }
          return _darkColors.foreground;
        }),
        textStyle: WidgetStatePropertyAll(CommonTypography.button),
      ),
    ),
    extensions: [_darkColors, _textTheme],
  );
}

/// Convenience accessors so widgets can write `context.theme.colors.primary`
/// instead of `Theme.of(context).extension<CommonColorsExtension>()!`.
/// Falls back to light defaults if the extension is missing.
extension CommonThemeExtension on ThemeData {
  CommonColorsExtension get colors {
    return extension<CommonColorsExtension>() ?? CommonTheme._lightColors;
  }

  CommonTextExtension get textTheme {
    return extension<CommonTextExtension>() ?? CommonTheme._textTheme;
  }
}

/// Shorthand for `Theme.of(context)` — allows `context.theme`.
extension ThemeGetter on BuildContext {
  ThemeData get theme => Theme.of(this);
}
