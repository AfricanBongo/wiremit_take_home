import 'package:material_ui/material_ui.dart';

import '../../theme/common_dimens.dart';

class CommonCheckbox extends StatelessWidget {
  final Widget text;
  final bool state;
  final Function(bool state)? onStateChanged;

  const CommonCheckbox({
    super.key,
    required this.text,
    required this.state,
    this.onStateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox.adaptive(
          value: state,
          onChanged: (value) => onStateChanged?.call(value!),
        ),
        Flexible(child: text),
      ],
    );
  }
}
