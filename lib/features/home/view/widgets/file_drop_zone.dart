import 'package:desktop_drop/desktop_drop.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sharez/features/home/view/widgets/drag_follower.dart';

/// Wraps the home screen so files dropped anywhere queue for sharing, and
/// follows the pointer with a hint while they are over the window.
class FileDropZone extends StatefulWidget {
  const FileDropZone({
    super.key,
    required this.child,
    required this.onFilesDropped,
  });

  final Widget child;

  /// Called with the dropped files, already turned into platform files.
  final void Function(List<PlatformFile> files) onFilesDropped;

  @override
  State<FileDropZone> createState() => _FileDropZoneState();
}

class _FileDropZoneState extends State<FileDropZone> {
  bool _dragging = false;
  Offset? _dragPosition;

  @override
  Widget build(BuildContext context) {
    return DropTarget(
      onDragEntered: (details) => setState(() {
        _dragging = true;
        _dragPosition = details.localPosition;
      }),
      onDragExited: (details) => setState(() {
        _dragging = false;
        _dragPosition = null;
      }),
      onDragUpdated: (details) => setState(() {
        _dragPosition = details.localPosition;
      }),
      onDragDone: (details) async {
        setState(() => _dragging = false);
        final files = <PlatformFile>[];
        for (final xFile in details.files) {
          files.add(
            PlatformFile(
              path: xFile.path,
              name: xFile.name,
              size: await xFile.length(),
            ),
          );
        }
        if (files.isNotEmpty) widget.onFilesDropped(files);
      },
      child: Stack(
        children: [
          widget.child,
          if (_dragging && _dragPosition != null)
            DragFollower(position: _dragPosition!),
        ],
      ),
    );
  }
}
