
import 'package:crud_factories/Backend/Global/controllers/LineSend.dart';
import 'package:crud_factories/Backend/Providers/LineSendProvider.dart';
import 'package:crud_factories/Objects/LineSend.dart';
import 'package:crud_factories/Widgets/genericCheckbox.dart' show genericCheckbox;
import 'package:crud_factories/Widgets/genericStateDropdown.dart';
import 'package:crud_factories/Widgets/textfield.dart';
import 'package:crud_factories/generated/l10n.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget targetSend ({
  required BuildContext context,
  required LineSendController line,
  required bool selectLine,
  required bool editable,
  required SendFilter? filter,
  required Function(bool?) onSendChanged,
  required ValueChanged<LineSendState> onStateChanged,
  required ValueChanged<String> onObservationChanged,
}){

  String campKey = filter == SendFilter.date
                  ? line.factory
                  : line.date ;
     return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
             color: !editable
                 ? selectLine
                     ? const Color(0xFFE8F3E9)
                     : const Color(0xFFF1F2F1)
                 : const Color(0xFFF1F2F1),
             borderRadius: BorderRadius.circular(12),
             border: Border.all(
                color: !editable && selectLine
                      ? const Color(0xFF4CAF50)
                      : const Color(0xFFD6D6D6),
             )
        ),
        child: Column(
            children: [
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Text(campKey),
                   if(!editable)
                   Flexible(
                     child: genericCheckbox(
                         text: S.of(context).select,
                         value: selectLine,
                         onChanged: onSendChanged
                     ),
                   ),
                 ],
               ),

              Row(
                children: [
                  Text(S.of(context).state),
                  const SizedBox(width: 20,),
                  Expanded(
                    child: genericStsateDropdown(
                      context: context,
                      value: line.state,
                      onChanged: (value) {
                        line.state = value;
                        onStateChanged(value);
                      },
                    ),
                  ),
                ],
              ),

                 Row(
                      children: [
                        Expanded(
                          child: defaultTextfield(
                              nameCamp: S.of(context).observations,
                              controllerCamp: line.observations,
                              context: context,
                              onChanged: onObservationChanged
                          ),
                        ),
                      ],
                    ),

            ],
        )
     );
}