
import 'package:flutter/material.dart';

Widget genericCheckbox({
  required String text,
  required bool value,
  required ValueChanged<bool?> onChanged,
}) {
  return LayoutBuilder(
    builder: (context, constrains) {
      return Padding(
        padding: const EdgeInsets.only(top: 10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
                Checkbox(
                  value: value,
                  onChanged: onChanged,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: const VisualDensity(
                    horizontal: -4,
                    vertical: -4,
                  ),
                ),
                const SizedBox(width: 4),
                if(constrains.maxWidth > 300)...[
                  Flexible(
                      child: Text(text)
                  ),
                ]

          ],
        ),
      );
    }
  );
}