import 'package:crud_factories/Widgets/headAlertDialog.dart';
import 'package:crud_factories/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:window_manager/window_manager.dart';


void closeAlert(BuildContext  context) {

  showDialog(
      context: context,
      builder: (BuildContext dialogContext) {

        final screenWidth = MediaQuery.of(dialogContext).size.width;
        final screenHeight =  MediaQuery.of(dialogContext).size.height;

        if (screenWidth < 305 || screenHeight <175) {
          return const SizedBox.shrink();
        }
        return  Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
              child: SizedBox(
                width: screenWidth * 0.3,
                height: 175,
                child: Column(
                  children: [
                   headDialog(title:S.of(dialogContext).Application_exit),
                    Expanded(
                      child: Padding(
                      padding: EdgeInsets.symmetric(
                         horizontal: 20,
                         vertical: 15
                      ),
                      child: Center(
                        child: Text(S.of(dialogContext).confirm_exit_application,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,),
                      ),
                    ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 20,
                        right: 20,
                        bottom: 15,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: MaterialButton(
                              color: Colors.lightBlue,
                              child: Text(
                                  S.of(dialogContext).yes,
                                style: TextStyle(color: Colors.white),
                              ),
                              onPressed: () async {
                                Navigator.of(dialogContext).pop(false);
                                await windowManager.destroy();
                              },
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: MaterialButton(
                              color: Colors.lightBlue,
                              child: Text(
                                  S.of(dialogContext).no,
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
             ]
              )
          ),
          );

      });
}






