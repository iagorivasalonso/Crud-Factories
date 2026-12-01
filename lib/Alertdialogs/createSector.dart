
import 'package:crud_factories/Alertdialogs/warning.dart';
import 'package:crud_factories/Backend/Providers/EditStateProvider.dart';
import 'package:crud_factories/Frontend/send_mail.dart';
import 'package:crud_factories/Objects/Sector.dart';
import 'package:crud_factories/Widgets/headAlertDialog.dart';
import 'package:crud_factories/Widgets/headView.dart';
import 'package:crud_factories/Widgets/materialButton.dart';
import 'package:crud_factories/Widgets/textfield.dart';
import 'package:crud_factories/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


Future<Sector?> createSector(BuildContext  context, [Sector? sectorOld]) async {

    final controllerSector = TextEditingController(
      text: sectorOld?.name ?? '',
    );

    final isEdit = sectorOld != null;

    String title = isEdit
            ? S.of(context).edition_of_the_sector
            : S.of(context).creation_of_the_sector;

    String action = isEdit
        ? S.of(context).save_sector
        : S.of(context).create_sector;
    Sector? sector;
    try{
      sector = await showDialog<Sector>(
          context: context,
          builder: (BuildContext dialogContext) {

            final screenWidth = MediaQuery.of(dialogContext).size.width;
            final screenHeight = MediaQuery.of(context).size.height;
            print(screenHeight);
            final horizontalPadding = screenWidth < 400 ? 15.0 : 35.0;

            Future<void> closeDialog() async {
              final hasChanges =
                  controllerSector.text.trim() != (sectorOld?.name ?? '');

              if (hasChanges) {
                final confirmExit = await warning(
                  dialogContext,
                  S.of(dialogContext).unsaved_changes,
                );

                if (confirmExit == true && dialogContext.mounted) {
                  Navigator.of(dialogContext).pop();
                }
              } else {
                if (dialogContext.mounted) {
                  Navigator.of(dialogContext).pop();
                }
              }
            }
            if (screenHeight < 274) {
              return const SizedBox.shrink();
            }
            return PopScope(
              canPop: false,
              onPopInvokedWithResult:(didPop,result) async {

                if (didPop) return;

                await closeDialog();
              },
              child: Dialog(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: 220,
                      maxWidth: 400,
                      minWidth: 280,
                    ),
                    child: Column(
                      children: [
                        headDialog(
                          title: title,
                          onClose: closeDialog,
                        ),
                        Padding(
                          padding: EdgeInsets.only(top:20.0,left: horizontalPadding),
                          child: headView(
                              title: S.of(context).name_sector
                          ),
                        ),
                        Flexible(
                          flex:1,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                            child: defaultTextfield(
                              context: context,
                              nameCamp:"",
                              controllerCamp: controllerSector,
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        Flexible(
                          flex: 1,
                          child: materialButton(
                            nameAction: action,
                            function:  () {
                              final name = controllerSector.text.trim();

                              if (name.isEmpty) return;

                              Navigator.pop(
                                dialogContext,
                                Sector(
                                  id: sectorOld?.id ?? '',
                                  name: name,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  )
              ),
            );
          });
    } finally {
     context.read<EditStateProvider>().clear();
      controllerSector.dispose();
    }

     return sector;

}


