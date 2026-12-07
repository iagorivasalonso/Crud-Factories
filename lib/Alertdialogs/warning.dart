import 'package:crud_factories/Widgets/headAlertDialog.dart';
import 'package:crud_factories/generated/l10n.dart';
import 'package:flutter/material.dart';


Future<bool> warning(BuildContext  context,String action) async{

  bool? campEmpty = await showDialog(
     context: context,
     barrierDismissible: true,
     builder: (BuildContext dialogContext, ) {


       final screenWidth = MediaQuery.of(dialogContext).size.width;
       final screenHeight =  MediaQuery.of(dialogContext).size.height;

       if (screenWidth < 300 || screenHeight < 185) {
         return const SizedBox.shrink();
       }
       return Dialog(
           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
           child: SizedBox(
             width: screenWidth * 0.3,
             height: 195,
             child: Column(
               children: [
                 headDialog(
                   title: S.of(dialogContext).careful,
                   onClose: () {
                     Navigator.of(dialogContext).pop(false);
                   },
                 ),
                 Expanded(
                   child: Padding(
                     padding:  const EdgeInsets.only(left: 25,top: 25),
                     child: Text(action,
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
                   child: Row(
                     children: [
                       Expanded(
                         child: MaterialButton(
                           child: Text(S.of(dialogContext).yes,
                             style: TextStyle(color: Colors.white),),
                           color: Colors.lightBlue,
                           onPressed:(){
                             Navigator.of(dialogContext).pop(true);
                           },

                         ),
                       ),
                       const SizedBox(width: 15),
                       Expanded(
                         child: MaterialButton(
                           child: Text(S.of(dialogContext).no,
                             style: TextStyle(color: Colors.white),),
                             color: Colors.lightBlue,
                             onPressed:(){
                               Navigator.of(dialogContext).pop(false);
                             },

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

  return campEmpty ?? false;
}
