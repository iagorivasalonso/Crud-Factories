import 'package:crud_factories/Widgets/headAlertDialog.dart';
import 'package:crud_factories/generated/l10n.dart';
import 'package:flutter/material.dart';


Future<bool> noFind(BuildContext context,String stringDialog) async {

  bool? result = await showDialog<bool>(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext dialogContext) {


      final screenWidth = MediaQuery.of(dialogContext).size.width;
      final screenHeight =  MediaQuery.of(dialogContext).size.height;

      if (screenWidth < 300 || screenHeight <190) {
        return const SizedBox.shrink();
      }
      return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
          child: SizedBox(
            width: screenWidth * 0.3,
            height: 190,
            child: Column(
              children: [
                headDialog(title: S.of(context).error,
                onClose:() {
                         Navigator.of(dialogContext).pop(false);
                    },
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 15,
                      top: 35,
                    ),
                    child:  Text(stringDialog,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(
                    left: 20,
                    right: 20,
                    bottom: 15,
                  ),
                  child: MaterialButton(
                    color: Colors.lightBlue,
                    child:  Text(
                      S.of(dialogContext).acept,
                      style: TextStyle(color: Colors.white),
                    ),
                    onPressed: () {
                      Navigator.of(dialogContext).pop(false);
                    },
                  ),
                ),

              ],
            ),
          ),

      );
    },
  );


  return result ?? false;
}





