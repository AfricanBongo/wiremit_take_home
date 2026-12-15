import 'package:material_ui/material_ui.dart';

/// A [ThemeExtension] that exposes the app's semantic colour slots.
///
/// Attach an instance to [ThemeData.extensions] for each brightness, then
/// retrieve it anywhere with:
/// ```dart
/// Theme.of(context).extension<CommonColorsExtension>()!
/// ```
/// Flutter calls [lerp] when animating between themes (e.g. light ↔ dark),
/// and [copyWith] when a theme is partially overridden.
class CommonColorsExtension extends ThemeExtension<CommonColorsExtension> {
  final Color background;
  final Color surface;
  final Color surfaceStrong;
  final Color surfaceSoft;
  final Color surface0;
  final Color foreground;
  final Color foregroundMuted;
  final Color foregroundSubtle;
  final Color primary;
  final Color primaryStrong;
  final Color primarySoft;
  final Color onPrimary;
  final Color onPrimarySoft;
  final Color focusRing;
  final Color border;
  final Color borderSubtle;
  final Color borderStrong;
  final Color disabledBg;
  final Color disabledFg;
  final Color disabledBorder;
  final Color error;
  final Color onError;
  final Color errorSoft;
  final Color onErrorSoft;
  final Color warning;
  final Color onWarning;
  final Color success;
  final Color onSuccess;
  final Color successSoft;
  final Color onSuccessSoft;
  final Color textPrimary;
  final Color textSecondary;

  const CommonColorsExtension({
    required this.background,
    required this.surface,
    required this.surfaceStrong,
    required this.surfaceSoft,
    required this.surface0,
    required this.foreground,
    required this.foregroundMuted,
    required this.foregroundSubtle,
    required this.primary,
    required this.primaryStrong,
    required this.primarySoft,
    required this.onPrimary,
    required this.onPrimarySoft,
    required this.focusRing,
    required this.border,
    required this.borderSubtle,
    required this.borderStrong,
    required this.disabledBg,
    required this.disabledFg,
    required this.disabledBorder,
    required this.error,
    required this.onError,
    required this.errorSoft,
    required this.onErrorSoft,
    required this.warning,
    required this.onWarning,
    required this.success,
    required this.onSuccess,
    required this.successSoft,
    required this.onSuccessSoft,
    required this.textPrimary,
    required this.textSecondary,
  });

  @override
  CommonColorsExtension copyWith({
    Color? background,
    Color? surface,
    Color? surfaceStrong,
    Color? surfaceSoft,
    Color? surface0,
    Color? foreground,
    Color? foregroundMuted,
    Color? foregroundSubtle,
    Color? primary,
    Color? primaryStrong,
    Color? primarySoft,
    Color? onPrimary,
    Color? onPrimarySoft,
    Color? focusRing,
    Color? border,
    Color? borderSubtle,
    Color? borderStrong,
    Color? disabledBg,
    Color? disabledFg,
    Color? disabledBorder,
    Color? error,
    Color? onError,
    Color? errorSoft,
    Color? onErrorSoft,
    Color? warning,
    Color? onWarning,
    Color? success,
    Color? onSuccess,
    Color? successSoft,
    Color? onSuccessSoft,
    Color? textPrimary,
    Color? textSecondary,
  }) {
    return CommonColorsExtension(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceStrong: surfaceStrong ?? this.surfaceStrong,
      surfaceSoft: surfaceSoft ?? this.surfaceSoft,
      surface0: surface0 ?? this.surface0,
      foreground: foreground ?? this.foreground,
      foregroundMuted: foregroundMuted ?? this.foregroundMuted,
      foregroundSubtle: foregroundSubtle ?? this.foregroundSubtle,
      primary: primary ?? this.primary,
      primaryStrong: primaryStrong ?? this.primaryStrong,
      primarySoft: primarySoft ?? this.primarySoft,
      onPrimary: onPrimary ?? this.onPrimary,
      onPrimarySoft: onPrimarySoft ?? this.onPrimarySoft,
      focusRing: focusRing ?? this.focusRing,
      border: border ?? this.border,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      borderStrong: borderStrong ?? this.borderStrong,
      disabledBg: disabledBg ?? this.disabledBg,
      disabledFg: disabledFg ?? this.disabledFg,
      disabledBorder: disabledBorder ?? this.disabledBorder,
      error: error ?? this.error,
      onError: onError ?? this.onError,
      errorSoft: errorSoft ?? this.errorSoft,
      onErrorSoft: onErrorSoft ?? this.onErrorSoft,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successSoft: successSoft ?? this.successSoft,
      onSuccessSoft: onSuccessSoft ?? this.onSuccessSoft,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
    );
  }

  @override
  CommonColorsExtension lerp(
      covariant ThemeExtension<CommonColorsExtension>? other, double t) {
    if (other is! CommonColorsExtension) return this;
    return CommonColorsExtension(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceStrong: Color.lerp(surfaceStrong, other.surfaceStrong, t)!,
      surfaceSoft: Color.lerp(surfaceSoft, other.surfaceSoft, t)!,
      surface0: Color.lerp(surface0, other.surface0, t)!,
      foreground: Color.lerp(foreground, other.foreground, t)!,
      foregroundMuted: Color.lerp(foregroundMuted, other.foregroundMuted, t)!,
      foregroundSubtle:
          Color.lerp(foregroundSubtle, other.foregroundSubtle, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryStrong: Color.lerp(primaryStrong, other.primaryStrong, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      onPrimarySoft: Color.lerp(onPrimarySoft, other.onPrimarySoft, t)!,
      focusRing: Color.lerp(focusRing, other.focusRing, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      disabledBg: Color.lerp(disabledBg, other.disabledBg, t)!,
      disabledFg: Color.lerp(disabledFg, other.disabledFg, t)!,
      disabledBorder: Color.lerp(disabledBorder, other.disabledBorder, t)!,
      error: Color.lerp(error, other.error, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
      errorSoft: Color.lerp(errorSoft, other.errorSoft, t)!,
      onErrorSoft: Color.lerp(onErrorSoft, other.onErrorSoft, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successSoft: Color.lerp(successSoft, other.successSoft, t)!,
      onSuccessSoft: Color.lerp(onSuccessSoft, other.onSuccessSoft, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
    );
  }
}
