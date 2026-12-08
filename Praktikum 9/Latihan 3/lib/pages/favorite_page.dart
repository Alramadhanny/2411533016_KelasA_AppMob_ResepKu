import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resepku/models/favorite.dart';
import 'package:resepku/pages/detail_page.dart';
import 'package:resepku/provider/favorite_provider.dart';
import 'package:resepku/provider/settings_provider.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  Future<void> _editNote(BuildContext context, Favorite item) async {
    final note = await showDialog<String>(
      context: context,
      builder: (context) => _NoteDialog(initial: item.note),
    );
    // null = Batal ditekan; halaman juga dapat sudah ditutup selama menunggu
    if (note == null || !context.mounted) return;
    await context
        .read<FavoriteProvider>()
        .updateNote(item.recipe.id, note.trim());
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorit Saya'),
        actions: [
          // Latihan 1 Modul 9 — pilihan urutan favorit
          PopupMenuButton<FavoriteSort>(
            tooltip: 'Urutkan',
            icon: const Icon(Icons.sort),
            initialValue: settings.sort,
            onSelected: settings.setSort,
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: FavoriteSort.newest,
                child: Text('Terbaru disimpan'),
              ),
              PopupMenuItem(
                value: FavoriteSort.name,
                child: Text('Nama A–Z'),
              ),
            ],
          ),
        ],
      ),
      body: Consumer<FavoriteProvider>(
        builder: (context, favorite, child) {
          if (favorite.count == 0) {
            return const Center(
              child: Text(
                'Belum ada resep favorit.\nTekan ikon hati di daftar resep.',
                textAlign: TextAlign.center,
              ),
            );
          }

          // Urutkan SALINAN list, bukan list milik provider
          final items = [...favorite.items];
          if (settings.sort == FavoriteSort.name) {
            items.sort((a, b) =>
                a.recipe.name.toLowerCase().compareTo(b.recipe.name.toLowerCase()));
          } else {
            items.sort((a, b) => b.savedAt.compareTo(a.savedAt));
          }

          return ListView(
            children: [
              for (final item in items)
                ListTile(
                  title: Text(item.recipe.name),
                  subtitle: Text(
                    '${item.note.isEmpty ? 'Belum ada catatan' : item.note}\n'
                    'Dimasak ${item.cookedCount} kali',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailPage(recipe: item.recipe),
                    ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Sudah dimasak',
                        icon: const Icon(Icons.soup_kitchen),
                        onPressed: () =>
                            favorite.incrementCooked(item.recipe.id),
                      ),
                      IconButton(
                        tooltip: 'Catatan',
                        icon: const Icon(Icons.edit_note),
                        onPressed: () => _editNote(context, item),
                      ),
                      IconButton(
                        tooltip: 'Hapus dari favorit',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => favorite.toggle(item.recipe),
                      ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Dialog catatan. StatefulWidget agar dapat membuat dan men-dispose
/// TextEditingController miliknya sendiri.
class _NoteDialog extends StatefulWidget {
  const _NoteDialog({required this.initial});

  final String initial;

  @override
  State<_NoteDialog> createState() => _NoteDialogState();
}

class _NoteDialogState extends State<_NoteDialog> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Catatan pribadi'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLines: 3,
        decoration: const InputDecoration(hintText: 'Contoh: kurangi garam'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
