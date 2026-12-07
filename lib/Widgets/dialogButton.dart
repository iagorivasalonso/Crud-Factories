
import 'package:flutter/material.dart';

Widget dialogButton<T> (
    BuildContext context,
    String text,
    T result,
    ) {

  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: MaterialButton(
      color: Colors.lightBlue,
      child: Text(text,
        style: const TextStyle( color: Colors.white),
      ),
      onPressed: () {
        Navigator.of(context).pop<T>(result);
      },
    ),
  );
}

