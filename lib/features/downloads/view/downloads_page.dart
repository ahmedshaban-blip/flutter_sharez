import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/data/model/download_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharez/features/downloads/controller/download_history_cubit.dart';
import 'package:flutter_sharez/features/downloads/view/widgets/download_tile.dart';
import 'package:flutter_sharez/features/downloads/view/widgets/no_downloads_state.dart';
import 'package:flutter_sharez/shared/helper/global_helper.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:open_filex/open_filex.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

@RoutePage(
  deferredLoading: true,
)
class DownloadsPage extends ConsumerStatefulWidget {
  const DownloadsPage({super.key});

  @override
  ConsumerState<DownloadsPage> createState() => _DownloadsPageState();
}

class _DownloadsPageState extends ConsumerState<DownloadsPage>
    with GlobalHelper {
  final Set<DownloadItem> _selectedItems = {};
  bool _isSelectionMode = false;

  void _toggleSelection(DownloadItem item) {
    setState(() {
      if (_selectedItems.contains(item)) {
        _selectedItems.remove(item);
        if (_selectedItems.isEmpty) _isSelectionMode = false;
      } else {
        _selectedItems.add(item);
        _isSelectionMode = true;
      }
    });
  }

  void _clearSelection() {
    setState(() {
      _isSelectionMode = false;
      _selectedItems.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = ref.watch(translationsPod);
    final history = context.watch<DownloadHistoryCubit>().state;
    final theme = ShadTheme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        leading: _isSelectionMode
            ? IconButton(
                onPressed: _clearSelection,
                icon: const Icon(LucideIcons.x),
              )
            : null,
        title: _isSelectionMode
            ? Text(t.selectedCount(n: _selectedItems.length))
            : Text(t.downloads),
        backgroundColor: theme.colorScheme.background,
        elevation: 0,
        actions: [
          if (_isSelectionMode) ...[
            IconButton(
              onPressed: () {
                context
                    .read<DownloadHistoryCubit>()
                    .deleteMultiple(_selectedItems.toList());
                _clearSelection();
              },
              icon: const Icon(LucideIcons.trash2, color: Colors.red),
            ),
          ] else if (history.isNotEmpty) ...[
            ShadTooltip(
              builder: (context) => Text(t.clearHistory),
              child: ShadButton.ghost(
                onPressed: () {
                  context.read<DownloadHistoryCubit>().clearHistory();
                },
                child: const Icon(LucideIcons.trash2, size: 20),
              ),
            ),
          ],
          const SizedBox(width: 8),
        ],
      ),
      body: history.isEmpty
          ? const NoDownloadsState()
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: history.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = history[index];
                final isSelected = _selectedItems.contains(item);

                return DownloadTile(
                  item: item,
                  isSelected: isSelected,
                  isSelectionMode: _isSelectionMode,
                  onTap: () {
                    if (_isSelectionMode) {
                      _toggleSelection(item);
                    } else {
                      _openFile(item);
                    }
                  },
                  onLongPress: () => _toggleSelection(item),
                  onOpen: () => _openFile(item),
                ).animate().fadeIn(duration: 400.ms, curve: Curves.easeOut).slideX(
                      begin: 0.2,
                      end: 0,
                      delay: (index * 50).ms,
                    );
              },
            ),
    );
  }

  Future<void> _openFile(DownloadItem item) async {
    if (await File(item.path).exists()) {
      await OpenFilex.open(item.path);
    } else {
      showErrorSnack(child: Text(ref.read(translationsPod).fileNotFound));
    }
  }

}
