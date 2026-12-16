
import 'package:crud_factories/Functions/manageState.dart' show manageState;
import 'package:crud_factories/Objects/LineSend.dart' show LineSendState;
import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart';

Widget genericStsateDropdown({
  required BuildContext context,
  required LineSendState value,
  required ValueChanged<LineSendState> onChanged,
   }) {

  return DropdownButtonFormField<LineSendState>(
    value: value,
    items: LineSendState.values
        .map((s) => DropdownMenuItem(
      value: s,
      child: Text(
        manageState.seeLanguage(context, s.name),
      ),
    )).toList(),
    onChanged: (newValue) {
      if (newValue != null) {
        onChanged(newValue);
      }
    },
  );
}