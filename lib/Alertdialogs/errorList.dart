
import 'package:crud_factories/Widgets/headAlertDialog.dart';
import 'package:crud_factories/generated/l10n.dart';
import 'package:flutter/material.dart';

Future<bool> showErrors(BuildContext context, List<String> errorFiles) async {

  double heightAlert = 185.0 + (errorFiles.length * 15.0);
  double dialogHeight = heightAlert.clamp(185.0, 400.0);

  bool? err = await showDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext dialogContext) {

      final screenWidth = MediaQuery.of(dialogContext).size.width;
      final screenHeight = MediaQuery.of(dialogContext).size.height;

      if(screenWidth < 300 || screenHeight < 210){
        return const SizedBox();
      }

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
                    }
                ),
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding:  const EdgeInsets.only(
                        left: 25,
                        top: 25,
                        right: 20,
                        bottom: 10
                    ),
                    child: ListView.builder(
                      itemCount: errorFiles.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Row(
                          children: [
                            Expanded(
                              child: Text(
                                errorFiles[index],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        );
                      },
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
                    onPressed: () async {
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
