import 'package:crud_factories/Alertdialogs/confirm.dart';
import 'package:crud_factories/Backend/core/controlsMessagesError/errors.dart' show CreateResult, EditResult, DeleteResult;
import 'package:crud_factories/Backend/Providers/FactoryProvider.dart';
import 'package:crud_factories/Backend/Providers/SectorProvider.dart' show CreateResult, SectorProvider, EditResult, DeleteResult;
import 'package:crud_factories/Widgets/headAlertDialog.dart';
import 'package:crud_factories/Widgets/tableEditSector.dart';
import 'package:crud_factories/generated/l10n.dart';
import 'package:fluent_ui/fluent_ui.dart' show FluentIcons;
import 'package:flutter/material.dart';
import 'package:crud_factories/Alertdialogs/createSector.dart';
import 'package:crud_factories/Alertdialogs/error.dart';
import 'package:crud_factories/Alertdialogs/warning.dart';
import 'package:crud_factories/Widgets/materialButton.dart';
import 'package:provider/provider.dart';



Future<void> adminSector(BuildContext context) async {

  return  showDialog(
    context: context,
    builder: (context) {

      final screenWidth = MediaQuery.of(context).size.width;
      final screenHeight = MediaQuery.of(context).size.height;

      if (screenHeight < 170) {
        return const SizedBox.shrink();
      }

       return Dialog(
         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
         child: SizedBox(
           width: screenWidth > 600 ? 500 : double.infinity,
           height: screenHeight * (screenWidth > 600 ? 0.78 : 0.88),
           child: Column(
             mainAxisAlignment: MainAxisAlignment.start,
             children: [
               headDialog(title: S.of(context).sector_management),
               const SizedBox(height: 25.0),
               Expanded(
                 child: Consumer<SectorProvider>(
                   builder: (context,providerSector,_){

                     if (providerSector.sectors.isEmpty) {
                       return Center(
                         child: Column(
                           mainAxisAlignment: MainAxisAlignment.start,
                           children: [
                             const Icon(
                               FluentIcons.folder_open,
                               size: 40,
                             ),
                             const SizedBox(height: 15),
                             Text(
                               S.of(context).no_sectors,
                               textAlign: TextAlign.center,
                             ),
                             const SizedBox(height: 10),
                             Text(
                               S.of(context).create_first_sector,
                               textAlign: TextAlign.center,
                             ),
                           ],
                         ),
                       );
                     }
                     return Padding(
                         padding: const EdgeInsets.only(left: 30.0, right: 30.0,bottom: 10.0),
                         child: tableEditSector(
                           sectors: providerSector.sectors,
                           onEdit: (index) => editSector(context, index),
                           onDelete: (index) => deleteSector(context, index),
                         )
                     );
                   },
                 ),
               ),
               const SizedBox(height: 10),
               Padding(
                 padding: const EdgeInsets.only(bottom: 15.0),
                 child: Wrap(
                   alignment: WrapAlignment.center,
                   spacing: 20,
                   runSpacing: 10,
                   children: [
                     materialButton(
                       nameAction: S.of(context).create,
                       function: () => newSector(context),
                     ),
                     materialButton(
                       nameAction: S.of(context).close,
                       function: () => Navigator.of(context).pop(false),
                     ),
                   ],
                 )
               ),
             ],
           ),
         ),
       );
    },
  );
}


Future<void> newSector(BuildContext context) async {

  final sector = await createSector(context);

  if (sector == null) {
    return;
  }

  final result = await context.read<SectorProvider>().create(sector!);

  switch (result) {
    case CreateResult.success:
      await confirm(context,S.of(context).sector_created_successfully);
      break;
    case CreateResult.alreadyExists:
      await error(context,S.of(context).sector_already_exists);
      break;
    case CreateResult.invalidData:
      await error(context, S.of(context).not_valid);
      break;
  }
}

Future<void> editSector(BuildContext context, int index) async {

  final providerSectors = context.read<SectorProvider>();

  final old = providerSectors.sectors[index];

  final updated = await createSector(context, old);

  if (updated == null) return;

  final result = await context.read<SectorProvider>().update(updated);

  switch (result) {
    case EditResult.success:
      await confirm(context,S.of(context).sector_edited_correctly);
      break;

    case EditResult.alreadyExists:
      await error(context, S.of(context).sector_already_exists);
      break;

    case EditResult.invalidData:
      await error(context, S.of(context).invalid_data);
      break;

    case EditResult.notFound:
      await error(context, S.of(context).sector_not_found);
      break;
    case EditResult.error:
      // TODO: Handle this case.
      throw UnimplementedError();
  }
}

Future<void> deleteSector(BuildContext context, int index) async {
  final confirmed = await warning(
    context,
    S.of(context).confirm_delete_sector,
  );

  if (confirmed != true) return;

  final provider = context.read<SectorProvider>();

  final result = await provider.delete(
    index,
    context.read<FactoryProvider>(),
  );

  switch (result) {
    case DeleteResult.success:
      await confirm(context,S.of(context).sector_delete_correctly);
      break;

    case DeleteResult.hasDependencies:
      await error(context, S.of(context).it_cannot_eliminate_the_sector_with_companies);
      break;

    case DeleteResult.notFound:
      await error(context,S.of(context).sector_not_found);
      break;

    case DeleteResult.error:
      // TODO: Handle this case.
      throw UnimplementedError();
  }
}
