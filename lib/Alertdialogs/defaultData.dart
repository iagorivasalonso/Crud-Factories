import 'package:crud_factories/Widgets/headAlertDialog.dart';
import 'package:crud_factories/generated/l10n.dart';
import 'package:flutter/material.dart';

enum FuenteData {
     defaultData,
     newData
}
Future<FuenteData?> defaultData (BuildContext  context) async {

         return await showDialog<FuenteData>(
                context: context,
                barrierDismissible: true,
                builder: (BuildContext dialogContext, ) {

                  final screenWidth = MediaQuery.of(dialogContext).size.width;
                  final screenHeight =  MediaQuery.of(dialogContext).size.height;

                  if (screenWidth < 300 || screenHeight < 210) {
                    return const SizedBox.shrink();
                  }


                  return  Dialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
                      child: SizedBox(
                        width: screenWidth * 0.3,
                        height: 175,
                        child: Column(
                          children: [
                            headDialog(
                                title: S.of(dialogContext).select_how_continue,
                            ),
                           Padding(
                                padding: const EdgeInsets.only(
                                   left: 20,
                                   right: 15,
                                   top: 35,
                                   bottom: 10,
                                ),
                                child: Text(S.of(dialogContext).no_data_available,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,),
                              ),

                            Padding(
                              padding: const EdgeInsets.only(
                                top: 20,
                                left: 20,
                                right: 20,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: MaterialButton(
                                      color: Colors.lightBlue,
                                      child:  Text(S.of(dialogContext).view_demo,style:  TextStyle(color: Colors.white),),
                                      onPressed:() async {
                                        Navigator.of(dialogContext).pop(FuenteData.defaultData);
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Expanded(
                                    child: MaterialButton(
                                      color: Colors.lightBlue,
                                      child:  Text(S.of(dialogContext).load_data,style:  TextStyle(color: Colors.white),),
                                      onPressed:(){
                                        Navigator.of(dialogContext).pop(FuenteData.newData);
                                      },
                                    ),
                                  ),

                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );

                });
}
