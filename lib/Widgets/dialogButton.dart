
import 'package:crud_factories/Widgets/materialButton.dart' show materialButton;
import 'package:flutter/material.dart';

Widget dialogButton<T> (
    BuildContext context,
    String text,
    T result,
    ) {

  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: materialButton(
      nameAction: text,
      function: () {
        Navigator.of(context).pop<T>(result);
      },
    ),
  );
}

