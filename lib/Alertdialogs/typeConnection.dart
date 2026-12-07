import 'package:crud_factories/Widgets/dialogButton.dart' show dialogButton;
import 'package:crud_factories/Widgets/headAlertDialog.dart';
import 'package:crud_factories/generated/l10n.dart';
import 'package:flutter/material.dart';

enum FuentData {
  csv,
  sql,
  empty,
}

Future<FuentData?> TypeConnectionDialog (BuildContext  context) async {

  return await  showDialog<FuentData>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext dialogContext) {

        final screenWidth = MediaQuery.of(dialogContext).size.width;
        final screenHeight = MediaQuery.of(dialogContext).size.height;

        if(screenWidth < 300 || screenHeight < 210){
          return const SizedBox();
        }

        final isMobile = screenWidth < 430.0;

        return Dialog(
            insetPadding: const EdgeInsets.symmetric(
               horizontal: 15,
               vertical: 24
            ),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
            child: SizedBox(
              width: isMobile ? 300 : screenWidth * 0.3,
              height: isMobile ? 310 : 175,
              child: Column(
                children: [
                  headDialog(title: S.of(dialogContext).font_type,
                            onClose: (){
                              Navigator.of(dialogContext).pop(FuentData.empty);
                            }),
                  Expanded(
                    child: Padding(
                      padding:  EdgeInsets.only(
                          left: 20,
                          right: 15,
                          top: 15),
                      child: Text(S.of(dialogContext).what_type_of_database_do_you_want_to_use,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,),
                    ),
                  ),

                  Padding(
                      padding: const EdgeInsetsGeometry.only(bottom: 10),
                      child:  isMobile
                      ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          dialogButton<FuentData>(
                            dialogContext,
                            S.of(dialogContext).csv,
                            FuentData.csv,
                          ),
                          dialogButton<FuentData>(
                            dialogContext,
                            S.of(dialogContext).sql,
                            FuentData.sql,
                          ),
                          dialogButton<FuentData>(
                            dialogContext,
                            S.of(dialogContext).new_male,
                            FuentData.empty,
                          ),
                        ],
                      )
                      : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: dialogButton<FuentData>(
                                  dialogContext,
                                  S.of(dialogContext).csv,
                                  FuentData.csv,
                                ),
                              ),
                              Flexible(
                                child: dialogButton<FuentData>(
                                  dialogContext,
                                  S.of(dialogContext).sql,
                                  FuentData.sql,
                                ),
                              ),
                              Flexible(
                                child: dialogButton<FuentData>(
                                  dialogContext,
                                  S.of(dialogContext).new_male,
                                  FuentData.empty,
                                ),
                              ),
                            ],
                  ),
                  )

                ],
              ),
            ),
        );

      });

}


