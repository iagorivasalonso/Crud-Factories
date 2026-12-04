import 'package:crud_factories/Widgets/headAlertDialog.dart';
import 'package:crud_factories/generated/l10n.dart';
import 'package:crud_factories/helpers/localization_helper.dart';
import 'package:flutter/material.dart';


Future<bool> confirmDelete(BuildContext  context, String array) async {

   bool? regisDelete = await showDialog<bool>(
       context: context,
       builder: (BuildContext dialogContext) {


         final screenWidth = MediaQuery.of(dialogContext).size.width;
         final screenHeight =  MediaQuery.of(dialogContext).size.height;

         if (screenWidth < 300 || screenHeight <185) {
           return const SizedBox.shrink();
         }
         return Dialog(
             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
             child: SizedBox(
               width: screenWidth * 0.3,
               height: 175,
               child: Column(
                 children: [
                   headDialog(title:S.of(dialogContext).delete,
                   onClose: () {
                         Navigator.of(dialogContext).pop(true);
                    },
                   ),
                   Expanded(
                     child: Padding(
                       padding:  const EdgeInsets.only(
                           left: 20,
                           right: 15,
                           top: 30
                       ),
                       child: Text(LocalizationHelper.supr_array(dialogContext, array),
                         maxLines: 2,
                         overflow: TextOverflow.ellipsis,),
                     ),
                   ),

                   Padding(
                     padding:  const EdgeInsets.only(
                       left: 20,
                       right: 20,
                       bottom: 15,
                     ),
                     child: Row(
                       children: [
                         Expanded(
                           child: MaterialButton(
                             color: Colors.lightBlue,
                             child: Text(S.of(dialogContext).yes,style: TextStyle(color: Colors.white),),
                             onPressed:() async {
                               Navigator.of(dialogContext).pop(true);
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
                 ],
               ),
             ),
         );
       });


   return regisDelete ?? false;
}



