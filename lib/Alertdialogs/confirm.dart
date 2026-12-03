import 'package:crud_factories/Widgets/headAlertDialog.dart';
import 'package:crud_factories/generated/l10n.dart';
import 'package:flutter/material.dart';


Future<bool> confirm(BuildContext  context, String action) async {

  bool? conf = await showDialog<bool>(
       context: context,
       builder: (BuildContext dialogContext) {

         final screenWidth = MediaQuery.of(dialogContext).size.width;
         final screenHeight =  MediaQuery.of(dialogContext).size.height;

         final dialogHeight = action.length > 60 ? 230.0 : 215.0;

         if (screenWidth < 250 || screenHeight < dialogHeight) {
           return const SizedBox.shrink();
         }


         return Dialog(
             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
             child: SizedBox(
                 width:  screenWidth < 400 ? double.infinity : 320,
                 height: dialogHeight,
                 child: Column(
                     children: [
                       headDialog(
                           title:S.of(dialogContext).confirm,
                           onClose: () {
                                Navigator.of(dialogContext).pop(true);
                           },
                       ),
                       Expanded(
                         child: Padding(
                         padding: const EdgeInsets.only(
                           left: 20,
                           right: 15,
                           top: 35,
                         ),
                         child: Text(
                           action,
                           textAlign: TextAlign.center,
                           maxLines: 3,
                           overflow: TextOverflow.ellipsis,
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
                           child:  Text(
                             S.of(dialogContext).acept,
                             style: TextStyle(color: Colors.white),
                           ),
                           onPressed: () async {
                             Navigator.of(dialogContext).pop(true);
                           },
                         ),
                       ),
                     ]
                 )
             ),
         );

       });
   return conf ?? false;
}


