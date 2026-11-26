import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/student_theme.dart';
import 'TaiLieuData.dart';

class GhiChu extends StatefulWidget {
  final int? noteId;
  final String? initialTitle;
  final String? initialSubject;
  final bool embedded;

  const GhiChu({
    super.key,
    this.noteId,
    this.initialTitle,
    this.initialSubject,
    this.embedded = false,
  });

  @override
  GhiChuState createState() => GhiChuState();
}

class GhiChuState extends State<GhiChu> {
  String search = '';
  bool _loading = true;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    try {
      await TaiLieuStore.loadNotes();
      if (!mounted) return;

      setState(() {
        _loading = false;
        _loadError = null;
      });

      if (widget.noteId != null || widget.initialTitle != null) {
        GhiChuItem? note;
        for (final item in TaiLieuStore.notes.value) {
          if (item.id == widget.noteId) {
            note = item;
            break;
          }
        }

        await _openEditor(note);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadError = e;
      });
    }
  }

  Future<void> _retryLoadNotes() async {
    setState(() {
      _loading = true;
      _loadError = null;
    });
    await _loadNotes();
  }

  Future<void> _openEditor(GhiChuItem? note) async {
    final titleController = TextEditingController(
      text: note?.title ?? widget.initialTitle ?? '',
    );

    final contentController = TextEditingController(text: note?.content ?? '');

    final subjects = [
      'Toán học',
      'Vật lý',
      'Hóa học',
      'Ngữ văn',
      'Tin học',
      'Ngoại ngữ',
      'Khác',
    ];

    String subject = note?.subject ?? widget.initialSubject ?? 'Toán học';

    if (!subjects.contains(subject)) {
      subject = 'Khác';
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _GhiChuEditor(
          note: note,
          titleController: titleController,
          contentController: contentController,
          initialSubject: subject,
          subjects: subjects,
        ),
      ),
    );

    // Không dispose controller ở đây vì màn hình editor
    // đã được đóng và tự quản lý vòng đời controller.
  }

  Future<void> _delete(GhiChuItem note) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xóa ghi chú?'),
        content: Text('Bạn có chắc muốn xóa "${note.title}" không?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    try {
      await TaiLieuStore.deleteNote(note.id);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Không thể xóa ghi chú: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StudentTheme.background(
        context,
        light: TLColors.background,
      ),
      appBar: widget.embedded
          ? null
          : AppBar(
              backgroundColor: StudentTheme.surface(context),
              surfaceTintColor: Colors.transparent,
              title: const Text(
                'Ghi chú của tôi',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              leading: IconButton(
                onPressed: () => Navigator.maybePop(context),
                icon: const Icon(Icons.arrow_back_ios_new_rounded),
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _loading || _loadError != null
            ? null
            : () => _openEditor(null),
        backgroundColor: TLColors.pink,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Tạo ghi chú',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _loadError != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Không thể tải ghi chú: $_loadError',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton(
                        onPressed: _retryLoadNotes,
                        child: const Text('Thử lại'),
                      ),
                    ],
                  ),
                ),
              )
            : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 10, 18, 12),
                    child: TextField(
                      onChanged: (value) {
                        setState(() => search = value);
                      },
                      decoration: InputDecoration(
                        hintText: 'Tìm kiếm ghi chú...',
                        prefixIcon: const Icon(
                          Icons.search,
                          color: TLColors.darkPink,
                        ),
                        filled: true,
                        fillColor: StudentTheme.surface(context),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ValueListenableBuilder<List<GhiChuItem>>(
                      valueListenable: TaiLieuStore.notes,
                      builder: (context, notes, _) {
                        final filtered = TaiLieuStore.sortedNotes.where((note) {
                          final q = search.toLowerCase();
                          return note.title.toLowerCase().contains(q) ||
                              note.subject.toLowerCase().contains(q) ||
                              note.content.toLowerCase().contains(q);
                        }).toList();

                        if (filtered.isEmpty) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(25),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.sticky_note_2_outlined,
                                    size: 65,
                                    color: TLColors.pink,
                                  ),
                                  SizedBox(height: 12),
                                  Text(
                                    'Chưa có ghi chú phù hợp',
                                    style: TextStyle(
                                      color: TLColors.muted,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        return ListView(
                          padding: const EdgeInsets.fromLTRB(18, 5, 18, 100),
                          children: [
                            Text(
                              '${filtered.length} ghi chú',
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w900,
                                color: TLColors.ink,
                              ),
                            ),
                            const SizedBox(height: 14),
                            for (final note in filtered)
                              InkWell(
                                onTap: () => _openEditor(note),
                                borderRadius: BorderRadius.circular(20),
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 13),
                                  padding: const EdgeInsets.all(18),
                                  decoration: TLColors.card(),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(9),
                                            decoration: BoxDecoration(
                                              color: TLColors.lightPink,
                                              borderRadius:
                                                  BorderRadius.circular(11),
                                            ),
                                            child: const Icon(
                                              Icons.edit_note_rounded,
                                              color: TLColors.darkPink,
                                            ),
                                          ),
                                          const SizedBox(width: 11),
                                          Expanded(
                                            child: Text(
                                              note.title,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w800,
                                                color: TLColors.ink,
                                              ),
                                            ),
                                          ),
                                          IconButton(
                                            tooltip: 'Ghim ghi chú',
                                            onPressed: () async {
                                              try {
                                                await TaiLieuStore.togglePin(
                                                  note.id,
                                                );
                                              } catch (e) {
                                                if (!context.mounted) return;
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      'Không thể ghim ghi chú: $e',
                                                    ),
                                                  ),
                                                );
                                              }
                                            },
                                            icon: Icon(
                                              note.pinned
                                                  ? Icons.push_pin_rounded
                                                  : Icons.push_pin_outlined,
                                              color: note.pinned
                                                  ? TLColors.darkPink
                                                  : TLColors.muted,
                                            ),
                                          ),
                                          PopupMenuButton<String>(
                                            onSelected: (value) {
                                              if (value == 'edit') {
                                                _openEditor(note);
                                              } else if (value == 'delete') {
                                                _delete(note);
                                              }
                                            },
                                            itemBuilder: (_) => const [
                                              PopupMenuItem(
                                                value: 'edit',
                                                child: Text('Chỉnh sửa'),
                                              ),
                                              PopupMenuItem(
                                                value: 'delete',
                                                child: Text('Xóa ghi chú'),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        note.content.isEmpty
                                            ? 'Chưa có nội dung'
                                            : note.content,
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: TLColors.muted,
                                          height: 1.5,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        '${note.subject} • '
                                        '${TaiLieuStore.date(note.updatedAt)}',
                                        style: const TextStyle(
                                          color: TLColors.darkPink,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _GhiChuEditor extends StatefulWidget {
  final GhiChuItem? note;
  final TextEditingController titleController;
  final TextEditingController contentController;
  final String initialSubject;
  final List<String> subjects;

  const _GhiChuEditor({
    required this.note,
    required this.titleController,
    required this.contentController,
    required this.initialSubject,
    required this.subjects,
  });

  @override
  State<_GhiChuEditor> createState() => _GhiChuEditorState();
}

class _GhiChuEditorState extends State<_GhiChuEditor> {
  late String subject;
  late bool pinned;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    subject = widget.initialSubject;
    pinned = widget.note?.pinned ?? false;
  }

  @override
  void dispose() {
    widget.titleController.dispose();
    widget.contentController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final title = widget.titleController.text.trim();
    final content = widget.contentController.text.trim();

    if (_saving) return;
    if (title.isEmpty || content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập tiêu đề và nội dung.')),
      );
      return;
    }

    final note = GhiChuItem(
      id: widget.note?.id ?? DateTime.now().microsecondsSinceEpoch,
      title: title,
      subject: subject,
      content: content,
      pinned: pinned,
      updatedAt: DateTime.now(),
    );

    setState(() => _saving = true);
    try {
      await TaiLieuStore.saveNote(note);
      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Không thể lưu ghi chú: $e')));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: StudentTheme.background(
        context,
        light: TLColors.background,
      ),
      appBar: AppBar(
        backgroundColor: StudentTheme.surface(context),
        surfaceTintColor: Colors.transparent,
        title: Text(
          widget.note == null ? 'Tạo ghi chú' : 'Chỉnh sửa ghi chú',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: 'Ghim',
            onPressed: () => setState(() => pinned = !pinned),
            icon: Icon(
              pinned ? Icons.push_pin_rounded : Icons.push_pin_outlined,
              color: TLColors.darkPink,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(18),
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: TLColors.card(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Tiêu đề ghi chú',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: TLColors.ink,
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: widget.titleController,
                          maxLength: 100,
                          decoration: InputDecoration(
                            hintText: 'Ví dụ: Công thức quan trọng',
                            filled: true,
                            fillColor: TLColors.background,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(13),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Môn học',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: TLColors.ink,
                          ),
                        ),
                        const SizedBox(height: 10),
                        DropdownButtonFormField<String>(
                          value: subject,
                          isExpanded: true,
                          items: [
                            for (final item in widget.subjects)
                              DropdownMenuItem(value: item, child: Text(item)),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => subject = value);
                            }
                          },
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: TLColors.background,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(13),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Nội dung ghi chú',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: TLColors.ink,
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: widget.contentController,
                          minLines: 10,
                          maxLines: null,
                          keyboardType: TextInputType.multiline,
                          textAlignVertical: TextAlignVertical.top,
                          decoration: InputDecoration(
                            hintText:
                                'Viết những kiến thức quan trọng '
                                'bạn muốn ghi nhớ...',
                            filled: true,
                            fillColor: TLColors.background,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(13),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
              color: Colors.white,
              child: FilledButton.icon(
                onPressed: _saving ? null : _save,
                icon: const Icon(Icons.save_rounded),
                label: const Text(
                  'Lưu ghi chú',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: TLColors.pink,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
