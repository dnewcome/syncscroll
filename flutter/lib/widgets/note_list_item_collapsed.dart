import 'package:flutter/material.dart';
import '../models/note.dart';

class NoteListItemCollapsed extends StatelessWidget {
  final Note note;
  final bool isSelected;
  final VoidCallback onTap;

  const NoteListItemCollapsed({
    super.key,
    required this.note,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(6),
          child: Container(
            height: 36,
            decoration: BoxDecoration(
              color: note.color.withValues(alpha: isSelected ? 0.9 : 0.5),
              borderRadius: BorderRadius.circular(6),
              border: isSelected
                  ? Border.all(
                      color: Theme.of(context).colorScheme.onSurface,
                      width: 2,
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
