import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/common_dimens.dart';
import '../../theme/common_palette.dart';
import '../../theme/common_theme.dart';

class CommonDebitCardFull extends StatelessWidget {
  final String cardholderName;
  final String cardNumber;
  final String expiry;
  final String? cvv;

  const CommonDebitCardFull({
    super.key,
    required this.cardholderName,
    required this.cardNumber,
    required this.expiry,
    this.cvv,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: 350, maxHeight: 208),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final height = constraints.maxHeight;
          final padding = height > 200 ? CommonDimens.s6 : CommonDimens.s4;

          return Stack(
            fit: StackFit.expand,
            children: [
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  // Only show border in dark mode so that the card remains
                  // clearly visible
                  border: context.theme.brightness == Brightness.light
                      ? null
                      : Border.all(color: context.theme.colors.border),
                  borderRadius: CommonDimens.r3,
                  boxShadow: context.theme.brightness == Brightness.dark
                      ? null
                      : [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.12),
                            blurRadius: 16,
                            offset: Offset(0, 12),
                            spreadRadius: 0,
                          ),
                        ],
                ),
                child: SvgPicture.asset(
                  'assets/illustrations/card-full.svg',
                  package: 'common_ui',
                  fit: BoxFit.cover,
                ),
              ),

              Positioned(
                left: padding,
                bottom: height * 0.35,
                child: Text(
                  cardNumber,
                  style: context.theme.textStyles.title.copyWith(
                    color: CommonPalette.textPrimaryDark,
                  ),
                ),
              ),

              if (cvv != null)
                Positioned(
                  right: padding,
                  bottom: height * 0.35,
                  child: CardDetail(label: 'cvv', value: cvv!),
                ),

              Positioned(
                left: padding,
                bottom: CommonDimens.s3,
                child: CardDetail(label: 'cardholder', value: cardholderName),
              ),

              Positioned(
                right: padding,
                bottom: CommonDimens.s3,
                child: CardDetail(label: 'expires', value: expiry),
              ),
            ],
          );
        },
      ),
    );
  }
}

class CardDetail extends StatelessWidget {
  final String label;
  final String value;

  const CardDetail({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    // Always keep colors of components to deeply contrast the card (WCAG AA), since it
    // has a dark background consistent since in real life no card adapts
    // to light/dark mode lol

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: context.theme.textStyles.caption1.copyWith(
            color: CommonPalette.primarySoftLight,
          ),
        ),
        Text(
          value.toUpperCase(),
          style: context.theme.textStyles.body2.copyWith(
            color: CommonPalette.textPrimaryDark,
          ),
        ),
      ],
    );
  }
}
