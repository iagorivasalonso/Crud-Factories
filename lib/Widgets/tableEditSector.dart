import 'package:crud_factories/Objects/Sector.dart' show Sector;
import 'package:flutter/material.dart';



class tableEditSector extends StatelessWidget {

  final List<Sector> sectors;
  final Function(int) onEdit;
  final Function(int) onDelete;

  const tableEditSector({
    required this.sectors,
    required this.onEdit,
    required this.onDelete,
    super.key});

  @override
  Widget build(BuildContext context) {



    return ListView.builder(
        itemCount: sectors.length,
        itemBuilder: (context, index){

          final width = MediaQuery.of(context).size.width;

              final name = Text(sectors[index].name);

              final actions = Row(
                     mainAxisSize: MainAxisSize.min,
                     children: [
                       IconButton(
                         icon: const Icon(Icons.edit, color: Colors.blue),
                         constraints: const BoxConstraints(
                           minWidth: 36,
                           minHeight: 36,
                         ),
                         padding: EdgeInsets.zero,
                         visualDensity: VisualDensity.compact,
                         onPressed: () => onEdit(index),
                       ),
                       IconButton(
                         icon: const Icon(Icons.delete, color: Colors.red),
                         constraints: const BoxConstraints(
                           minWidth: 36,
                           minHeight: 36,
                         ),
                         padding: EdgeInsets.zero,
                         visualDensity: VisualDensity.compact,
                         onPressed: () => onDelete(index),
                       ),
                     ],
              );

              if(width<400)
                 return Padding(
                    padding:  EdgeInsets.symmetric(vertical: width < 176 ? 0 : 1),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                             name,
                             if (width >= 176)
                             Align(
                                 alignment: Alignment.centerRight,
                                 child: actions,
                             )
                        ],
                    ),
                 );


            return ListTile(
                title: name,
                trailing: actions,

            );
        });
  }
}

