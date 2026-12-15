import 'package:material_ui/material_ui.dart';

import '../../theme/common_theme.dart';

class CommonSwitch extends StatefulWidget {
  final String label;
  final bool initialState;
  final Function(bool state)? onStateChanged;

  const CommonSwitch({
    super.key,
    required this.label,
    required this.initialState,
    this.onStateChanged,
  });

  @override
  State<CommonSwitch> createState() => _CommonSwitchState();
}

class _CommonSwitchState extends State<CommonSwitch> {
  bool _active = false;

  @override
  void initState() {
    super.initState();
    _active = widget.initialState;
  }

  void _changeActive(bool state) {
    widget.onStateChanged?.call(state);
    setState(() {
      _active = state;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(widget.label, style: context.theme.textStyles.body1),
        Switch.adaptive(value: _active, onChanged: _changeActive),
      ],
    );
  }
}
