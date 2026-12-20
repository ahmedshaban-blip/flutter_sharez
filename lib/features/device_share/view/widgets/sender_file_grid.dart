import 'package:file_sizes/file_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sharez/data/model/file_paths_model.dart';
import 'package:flutter_sharez/features/file_download_btn/view/file_download_btn.dart';
import 'package:flutter_sharez/shared/widget/file_icon.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The sender's files as a grid of cards, for wider windows.
class SenderFileGrid extends StatelessWidget {
  const SenderFileGrid({super.key, required this.filePathsModel});

  final FilePathsModel filePathsModel;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return GridView.builder(
      padding: const EdgeInsetsDirectional.only(bottom: 60, start: 16, end: 16),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 300,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 100,
      ),
      itemCount: filePathsModel.paths.length,
      itemBuilder: (context, index) {
        final filepath = filePathsModel.paths[index];
        return ShadCard(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              FileIcon(fileName: filepath.file.name, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      filepath.file.name,
                      style: theme.textTheme.p.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      FileSize.getSize(filepath.file.size),
                      style: theme.textTheme.muted.copyWith(fontSize: 11),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              FileDownloadBtn(filepath: filepath),
            ],
          ),
        );
      },
    );
  }
}
