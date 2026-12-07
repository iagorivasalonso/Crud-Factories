import 'package:crud_factories/Widgets/dialogButton.dart' show dialogButton;
import 'package:crud_factories/Widgets/headAlertDialog.dart';
import 'package:crud_factories/generated/l10n.dart';
import 'package:crud_factories/helpers/localization_helper.dart';
import 'package:flutter/material.dart';


Future<int> noCategory(BuildContext  context, String array) async {


  int? dato = await showDialog(
      context: context,
      builder: (BuildContext dialogContext) {

        final screenWidth = MediaQuery.of(dialogContext).size.width;
        final screenHeight = MediaQuery.of(dialogContext).size.height;

        if(screenWidth < 300 || screenHeight < 210){
          return const SizedBox();
        }

        final isMobile = screenWidth < 430.0;

       return  Dialog(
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
                  headDialog(title:S.of(dialogContext).category_error),
                  Expanded(
                    child: Padding(
                      padding:  const EdgeInsets.only(
                          left: 20,
                          right: 15,
                          top: 15
                      ),
                      child: Text(LocalizationHelper.no_array_BD(dialogContext, array),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      bottom: 5,
                    ),
                    child: isMobile
                     ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        dialogButton(
                          dialogContext,
                          S.of(dialogContext).create,
                          1,
                        ),
                        dialogButton(
                          dialogContext,
                          S.of(dialogContext).import,
                          2,
                        ),
                        dialogButton(
                          dialogContext,
                          S.of(dialogContext).cancel,
                          3,
                        ),
                      ],
                    )
                     : Row(
                      children: [
                        Expanded(
                          child: dialogButton(
                            dialogContext,
                            S.of(dialogContext).create,
                            1,
                          ),
                        ),
                        Expanded(
                          child: dialogButton(
                            dialogContext,
                            S.of(dialogContext).import,
                            2,
                          ),
                        ),
                        Expanded(
                          child: dialogButton(
                            dialogContext,
                            S.of(dialogContext).cancel,
                            3,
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
  return  dato ?? -3;
}


