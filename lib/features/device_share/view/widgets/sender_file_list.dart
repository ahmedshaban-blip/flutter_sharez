import 'package:file_sizes/file_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sharez/data/model/file_paths_model.dart';
import 'package:flutter_sharez/features/file_download_btn/view/file_download_btn.dart';
import 'package:flutter_sharez/shared/widget/file_icon.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The sender's files as a vertical list, one card per file.
class SenderFileList extends StatelessWidget {
  const SenderFileList({super.key, required this.filePathsModel});

  final FilePathsModel filePathsModel;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return ListView.builder(
      padding: const EdgeInsetsDirectional.only(bottom: 60, start: 8, end: 8),
      itemCount: filePathsModel.paths.length,
      itemBuilder: (context, index) {
        final filepath = filePathsModel.paths[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: ShadCard(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                FileIcon(fileName: filepath.file.name),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        filepath.file.name,
                        style: theme.textTheme.p.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        FileSize.getSize(filepath.file.size),
                        style: theme.textTheme.muted.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                FileDownloadBtn(filepath: filepath),
              ],
            ),
          ),
        );
      },
    );
  }
}
