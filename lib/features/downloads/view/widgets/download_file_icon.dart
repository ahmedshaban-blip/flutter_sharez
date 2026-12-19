import 'package:flutter/widgets.dart';
import 'package:flutter_sharez/data/model/download_item.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The icon for a downloaded file, from its extension.
IconData downloadFileIcon(String fileName) {
  final ext = fileName.split('.').last.toLowerCase();
  switch (ext) {
    case 'mp4' || 'mkv' || 'mov' || 'avi':
      return LucideIcons.video;
    case 'mp3' || 'wav' || 'm4a' || 'flac':
      return LucideIcons.music;
    case 'jpg' || 'jpeg' || 'png' || 'gif' || 'webp' || 'svg':
      return LucideIcons.image;
    case 'pdf':
      return LucideIcons.fileText;
    case 'zip' || 'rar' || '7z' || 'tar' || 'gz':
      return LucideIcons.fileArchive;
    default:
      return LucideIcons.file;
  }
}

/// The icon for one downloaded item.
IconData downloadIconFor(DownloadItem item) => downloadFileIcon(item.name);
