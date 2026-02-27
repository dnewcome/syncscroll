import 'package:flutter/material.dart';
import '../models/note.dart';
import '../widgets/note_list_panel.dart';
import '../widgets/note_detail_panel.dart';
import '../widgets/drag_handle.dart';
import 'note_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const double _minRatio = 0.08;
  static const double _maxRatio = 0.65;
  static const double _collapseThreshold = 0.15;
  static const double _defaultRatio = 0.4;
  static const double _handleWidth = 12;

  static const double _leftItemHeightExpanded = 76.0;
  static const double _leftItemHeightCollapsed = 40.0;

  double _splitRatio = _defaultRatio;
  String _searchQuery = '';
  bool _isDragging = false;
  Note? _selectedNote = mockNotes.first;

  final TextEditingController _searchController = TextEditingController();
  final ScrollController _leftScrollController = ScrollController();
  final ScrollController _rightScrollController = ScrollController();

  bool _isSyncingScroll = false;

  double get _leftItemHeight =>
      _splitRatio * 1000 < 120 // approximate: collapsed when listWidth < 120
          ? _leftItemHeightCollapsed
          : _leftItemHeightExpanded;

  List<Note> get _filteredNotes {
    if (_searchQuery.isEmpty) return mockNotes;
    final query = _searchQuery.toLowerCase();
    return mockNotes.where((note) {
      return note.title.toLowerCase().contains(query) ||
          note.body.toLowerCase().contains(query) ||
          note.summary.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _leftScrollController.addListener(_onLeftScroll);
  }

  void _onLeftScroll() {
    if (_isSyncingScroll) return;
    if (!_rightScrollController.hasClients) return;

    final leftOffset = _leftScrollController.offset;
    final leftH = _leftItemHeight;
    final rightH = _rightItemHeight;

    if (leftH <= 0 || rightH <= 0) return;

    final ratio = rightH / leftH;
    final rightOffset = leftOffset * ratio;

    _isSyncingScroll = true;
    _rightScrollController.jumpTo(
      rightOffset.clamp(0.0, _rightScrollController.position.maxScrollExtent),
    );
    _isSyncingScroll = false;

    // Update selected note based on top visible item.
    final filtered = _filteredNotes;
    if (filtered.isNotEmpty) {
      final topIndex =
          (leftOffset / leftH).round().clamp(0, filtered.length - 1);
      final newSelected = filtered[topIndex];
      if (_selectedNote?.id != newSelected.id) {
        setState(() {
          _selectedNote = newSelected;
        });
      }
    }
  }

  // The right item height is set to the viewport height of the right panel.
  // We store it after layout.
  double _rightItemHeight = 0;

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      final filtered = _filteredNotes;
      if (_selectedNote != null &&
          !filtered.any((n) => n.id == _selectedNote!.id)) {
        _selectedNote = filtered.isNotEmpty ? filtered.first : null;
      }
    });
    // Reset scroll when search changes.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_leftScrollController.hasClients) {
        _leftScrollController.jumpTo(0);
      }
      if (_rightScrollController.hasClients) {
        _rightScrollController.jumpTo(0);
      }
    });
  }

  void _onNoteSelected(Note note) {
    setState(() {
      _selectedNote = note;
    });
    // Scroll right panel to show this note.
    final filtered = _filteredNotes;
    final index = filtered.indexWhere((n) => n.id == note.id);
    if (index >= 0 && _rightScrollController.hasClients && _rightItemHeight > 0) {
      _isSyncingScroll = true;
      _rightScrollController.animateTo(
        (index * _rightItemHeight).clamp(
            0.0, _rightScrollController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
      _isSyncingScroll = false;
    }
  }

  void _onDragUpdate(DragUpdateDetails details, double totalWidth) {
    setState(() {
      _isDragging = true;
      final newRatio =
          (_splitRatio * totalWidth + details.delta.dx) / totalWidth;
      _splitRatio = newRatio.clamp(_minRatio, _maxRatio);
    });
  }

  void _onDragEnd(DragEndDetails details) {
    setState(() {
      _isDragging = false;
      if (_splitRatio < _collapseThreshold) {
        _splitRatio = _minRatio;
      }
    });
  }

  void _expandList() {
    setState(() {
      _splitRatio = _defaultRatio;
    });
  }

  void _openFullScreen(Note note) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => NoteDetailScreen(note: note),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _leftScrollController.dispose();
    _rightScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLow,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final totalWidth = constraints.maxWidth;
            final totalHeight = constraints.maxHeight;
            final listWidth = totalWidth * _splitRatio;
            final detailWidth = totalWidth - listWidth - _handleWidth;
            final duration = _isDragging
                ? Duration.zero
                : const Duration(milliseconds: 300);
            final curve = Curves.easeOutCubic;
            final filteredNotes = _filteredNotes;

            // Right item height = full viewport height so each detail fills
            // the panel.
            _rightItemHeight = totalHeight;

            return Row(
              children: [
                AnimatedContainer(
                  duration: duration,
                  curve: curve,
                  width: listWidth,
                  child: NoteListPanel(
                    notes: filteredNotes,
                    selectedNote: _selectedNote,
                    listWidth: listWidth,
                    searchController: _searchController,
                    scrollController: _leftScrollController,
                    itemHeight: _leftItemHeight,
                    onSearchChanged: _onSearchChanged,
                    onNoteSelected: _onNoteSelected,
                    onExpandList: _expandList,
                  ),
                ),
                DragHandle(
                  onDragUpdate: (details) =>
                      _onDragUpdate(details, totalWidth),
                  onDragEnd: _onDragEnd,
                ),
                AnimatedContainer(
                  duration: duration,
                  curve: curve,
                  width: detailWidth.clamp(0, totalWidth),
                  child: NoteDetailPanel(
                    notes: filteredNotes,
                    scrollController: _rightScrollController,
                    itemHeight: _rightItemHeight,
                    onNoteTap: _openFullScreen,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
