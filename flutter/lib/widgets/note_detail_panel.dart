import 'package:flutter/material.dart';
import '../models/note.dart';

class NoteDetailPanel extends StatelessWidget {
  final List<Note> notes;
  final ScrollController scrollController;
  final double itemHeight;
  final ValueChanged<Note> onNoteTap;

  const NoteDetailPanel({
    super.key,
    required this.notes,
    required this.scrollController,
    required this.itemHeight,
    required this.onNoteTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface.withValues(alpha: 0.92),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          bottomLeft: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(-2, 0),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: notes.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.note_outlined,
                    size: 48,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'No notes',
                    style: textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              controller: scrollController,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: notes.length,
              itemExtent: itemHeight,
              itemBuilder: (context, index) {
                final note = notes[index];
                return GestureDetector(
                  onTap: () => onNoteTap(note),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 4,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: note.color,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Hero(
                          tag: 'note_title_${note.id}',
                          child: Material(
                            type: MaterialType.transparency,
                            child: Text(
                              note.title,
                              style: textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          note.summary,
                          style: textTheme.titleSmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const Divider(height: 24),
                        Expanded(
                          child: Text(
                            note.body,
                            style: textTheme.bodyMedium?.copyWith(
                              height: 1.6,
                            ),
                            overflow: TextOverflow.fade,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
