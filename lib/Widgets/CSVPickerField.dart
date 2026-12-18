
import 'package:crud_factories/Backend/Providers/RoutesProvider.dart' show RoutesProvider;
import 'package:crud_factories/Functions/isNotAndroid.dart' show isNotMobile;
import 'package:crud_factories/Widgets/textfield.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'materialButton.dart';

class CSVPickerField extends StatelessWidget {

  final TextEditingController? controller;
  final String? value;
  final String campName;
  final String actionName;
  final Future<void> Function() function;
  final bool automatic;
  final int? index;

  const CSVPickerField({
    super.key,
    this.controller,
    this.value,
    required this.campName,
    required this.actionName,
    required this.function,
    this.index,
    this.automatic = false,
  });


  @override
  Widget build(BuildContext context) {
    
    final width = MediaQuery.of(context).size.width;

    final field = defaultTextfield(
      context: context,
      nameCamp: campName,
      controllerCamp: controller ?? TextEditingController(text: value),
      automatic: automatic,
    );

    final button = Padding(
      padding: EdgeInsets.only(
          top: isNotMobile() ? 15 : 5
      ),
      child: materialButton(
        nameAction: actionName,
        function: () async => await function(),
      ),
    );


    if (!isNotMobile()){
          return Column(
             crossAxisAlignment: CrossAxisAlignment.center,
             children: [
                field,
               //const SizedBox(height: 8),
                Align(
                   alignment: Alignment.centerRight,
                   child: button,
                )
             ],
          );
    }

    return Row(
      children: [
        Expanded(
          child: field
          ),
         button
      ],
    );
  }
}




