import 'package:crud_factories/Widgets/headAlertDialog.dart';
import 'package:crud_factories/generated/l10n.dart';
import 'package:flutter/material.dart';


Future<bool> error(BuildContext  context, String action, [format]) async {

  bool? err = await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext dialogContext) {

        final screenWidth = MediaQuery.of(dialogContext).size.width;
        final screenHeight = MediaQuery.of(dialogContext).size.height;

        if(screenWidth < 300 || screenHeight < 210){
             return const SizedBox();
        }

        final dialogHeight = format == null
             ? (action.length < 55 ? 175.0 : 200.0)
             : 215.0;

        return Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
            child: SizedBox(
              width: screenWidth * 0.3,
              height: dialogHeight,
              child: Column(
                children: [
                  headDialog(
                    title: S.of(dialogContext).error,
                    onClose: () {
                      Navigator.of(dialogContext).pop(false);
                    },
                  ),
                  Expanded(
                    child: Padding(
                      padding:  const EdgeInsets.only(left: 25,top: 20, right: 20, bottom: 10),
                      child: format == null
                        ? Column(
                        children: [
                          Expanded(
                            child: Text(action,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,),
                          ),
                        ],
                      )
                      :Column(
                        children: [
                          Expanded(
                            child: Text(action,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,),
                          ),

                          Expanded(
                            child: Text(format,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,),
                          ),
                        ],
                      ),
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
                          child: Text(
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
     return err ?? false;
}


