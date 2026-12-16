import 'package:crud_factories/Objects/Empleoye.dart';
import 'package:flutter/material.dart';



class ContactList extends StatelessWidget {
  final List<Empleoyee> contacsCurrent;
  final Empleoyee? selected;
  final Function(Empleoyee) onSelect;

  const ContactList({
    required this.contacsCurrent,
    required this.onSelect,
    this.selected,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 20,
      ),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(4),
        ),
        child: ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: contacsCurrent.length,
          itemBuilder: (context, index) {
            final employee = contacsCurrent[index];
            final isSelected = selected?.id == employee.id;

            return GestureDetector(
              onTap: () => onSelect(employee),
              child: Container(
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                alignment: Alignment.centerLeft,
                color: isSelected
                    ? Colors.blue.withValues(alpha: 0.2)
                    : Colors.transparent,
                child: Text(
                  employee.name,
                  style: const TextStyle(fontSize: 14),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
