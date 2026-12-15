import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../anim/common_anim.dart';
import '../../theme/common_dimens.dart';
import '../../theme/common_theme.dart';

class CommonPinput extends StatefulWidget {
  final void Function(String code) onCompleted;
  final bool enabled;
  final bool hasError;
  final bool isSuccess;
  final String? errorMessage;

  const CommonPinput({
    super.key,
    required this.onCompleted,
    this.enabled = true,
    this.hasError = false,
    this.isSuccess = false,
    this.errorMessage,
  });

  @override
  State<CommonPinput> createState() => _CommonPinputState();
}

class _CommonPinputState extends State<CommonPinput> {
  static const _length = 6;

  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  String _value = '';

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    setState(() {
      _value = value;
    });

    if (value.length == _length) {
      _focusNode.unfocus();
      widget.onCompleted(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _focusNode.requestFocus(),
      // Use LayoutBuilder so that it is responsive
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final totalSpacing = CommonDimens.s2 * (_length - 1);
            final cellWidth = (constraints.maxWidth - totalSpacing) / _length;
            final cellHeight = cellWidth * 1.3;

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: CommonDimens.s2,
                      children: List.generate(_length, (index) {
                        final isFilled = index < _value.length;
                        final isCursor =
                            index == _value.length &&
                            _focusNode.hasFocus &&
                            widget.enabled;

                        final char = isFilled ? _value[index] : '';

                        final borderColor = widget.hasError
                            ? context.theme.colors.error
                            : isCursor
                            ? context.theme.colors.focusRing
                            : isFilled
                            ? context.theme.colors.primary
                            : context.theme.colors.border;

                        final fillColor = !isFilled
                            ? context.theme.colors.background
                            : widget.hasError
                            ? context.theme.colors.errorSoft
                            : widget.isSuccess
                            ? context.theme.colors.primarySoft
                            : context.theme.colors.surfaceSoft;

                        return AnimatedContainer(
                          duration: CommonAnim.defaultDuration,
                          curve: CommonAnim.defaultCurve,
                          width: cellWidth,
                          height: cellHeight,
                          decoration: BoxDecoration(
                            color: fillColor,
                            borderRadius: CommonDimens.r2,
                            border: Border.all(
                              color: borderColor,
                              width: isCursor ? 2 : 1,
                            )
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            char,
                            style: context.theme.textStyles.title.copyWith(
                              color: context.theme.colors.textPrimary
                            ),
                          ),
                        );
                      }),
                    ),

                    // Invisible input, it sits on top and captures keyboard,
                    // like a keylogger lol, but safe
                    Opacity(opacity: 0, child: TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      enabled: widget.enabled,
                      keyboardType: TextInputType.number,
                      maxLength: _length,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: _onChanged,
                      decoration: const InputDecoration(counterText: ''),
                    ))
                  ],
                ),

                if (widget.errorMessage != null) ...[
                  SizedBox(height: CommonDimens.s2),
                  Text(
                    widget.errorMessage!,
                    style: context.theme.textStyles.caption1.copyWith(
                      color: context.theme.colors.error,
                    ),
                  ),
                ],
              ],
            );
          }
        ),
      ),
    );
  }
}
