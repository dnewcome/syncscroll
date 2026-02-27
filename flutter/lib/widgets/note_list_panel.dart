import 'package:flutter/material.dart';
import '../models/note.dart';
import 'note_list_item_expanded.dart';
import 'note_list_item_collapsed.dart';

class NoteListPanel extends StatelessWidget {
  final List<Note> notes;
  final Note? selectedNote;
  final double listWidth;
  final TextEditingController searchController;
  final ScrollController scrollController;
  final double itemHeight;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<Note> onNoteSelected;
  final VoidCallback onExpandList;

  const NoteListPanel({
    super.key,
    required this.notes,
    required this.selectedNote,
    required this.listWidth,
    required this.searchController,
    required this.scrollController,
    required this.itemHeight,
    required this.onSearchChanged,
    required this.onNoteSelected,
    required this.onExpandList,
  });

  bool get isCollapsed => listWidth < 120;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        if (isCollapsed)
          Padding(
            padding: const EdgeInsets.all(6),
            child: IconButton(
              icon: const Icon(Icons.search, size: 20),
              onPressed: onExpandList,
              style: IconButton.styleFrom(
                backgroundColor: colorScheme.surfaceContainerHighest,
              ),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
            child: TextField(
              controller: searchController,
              onChanged: onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search notes...',
                prefixIcon: const Icon(Icons.search, size: 20),
                suffixIcon: searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () {
                          searchController.clear();
                          onSearchChanged('');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: colorScheme.surfaceContainerHighest,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                isDense: true,
              ),
            ),
          ),
        Expanded(
          child: notes.isEmpty
              ? Center(
                  child: Text(
                    isCollapsed ? '' : 'No notes found',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                  ),
                )
              : ListView.builder(
                  controller: scrollController,
                  itemCount: notes.length,
                  itemExtent: itemHeight,
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  itemBuilder: (context, index) {
                    final note = notes[index];
                    final isSelected = note.id == selectedNote?.id;

                    if (isCollapsed) {
                      return NoteListItemCollapsed(
                        note: note,
                        isSelected: isSelected,
                        onTap: () => onNoteSelected(note),
                      );
                    }

                    return NoteListItemExpanded(
                      note: note,
                      isSelected: isSelected,
                      onTap: () => onNoteSelected(note),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
