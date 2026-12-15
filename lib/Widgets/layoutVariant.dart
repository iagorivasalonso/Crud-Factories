import 'package:crud_factories/Functions/isNotAndroid.dart';
import 'package:fluent_ui/fluent_ui.dart';

class layoutVariant extends StatelessWidget {

  final List<Widget> items;
  final CrossAxisAlignment crossAxisAlignment;

  const layoutVariant({
    super.key,
    required this.items,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {

   if(isNotMobile()) {
     return Row(
       crossAxisAlignment: crossAxisAlignment,
       mainAxisAlignment: MainAxisAlignment.start,
       children: items,
     );
   }

   return Column(
      crossAxisAlignment: crossAxisAlignment,
      mainAxisAlignment: MainAxisAlignment.start,
      children: items.map((item) {
           return item is Flexible
                 ? item.child
                 :item;
        }).toList(),
   );

  }
}
