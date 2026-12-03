
import 'package:crud_factories/Alertdialogs/typeConnection.dart';
import 'package:crud_factories/generated/l10n.dart';
import 'package:flutter/material.dart';

StatefulBuilder headDialog({

  required String title, VoidCallback? onClose}) {

  Color Cexit = Colors.lightBlue;

  return  StatefulBuilder(
    builder: (BuildContext context, void Function(void Function()) setState) =>Container(
      color: Colors.lightBlue,
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 15.0),
              child: Text(title,
                maxLines: 1,
                style:  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,),
            ),
          ),
          MouseRegion(
            child: Container(
              color: Cexit,
              height: 40,
              child: IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 36,
                  minHeight: 40,
                ),
                icon: const Icon(Icons.close),
                color: Colors.white,
                onPressed: (){
                  if (onClose != null) {
                    onClose();
                    return;
                  }
                  if (title == S.of(context).category_error) {
                    Navigator.of(context).pop(3);
                  } else {
                    Navigator.of(context).pop(FuentData.csv);
                  }

                },
              ),
            ),
            onHover: (s){
              setState(() {
                Cexit = Colors.red;
              });

            },
            onExit: (s){
              setState(() {
                Cexit = Colors.lightBlue;
              });
            },
          )

        ],
      ),
    ),
  );

}
