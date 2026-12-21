import 'package:file_picker/file_picker.dart';
import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/i18n/strings.g.dart';
import 'package:flutter_sharez/shared/helper/portal_page_document.dart';
import 'package:flutter_sharez/shared/helper/portal_preview_modal.dart';
import 'package:flutter_sharez/shared/helper/portal_script.dart';

/// The full page served to a browser that opens this device's address.
///
/// [files] is unused: the page fetches the list from `/filepath` and keeps it
/// current over the WebSocket, so an open tab never goes stale.
String htmlFiles({
  required List<PlatformFile> files,
  required ServerInfo serverInfo,
  required Translations t,
}) {
  return "${portalPageDocument(serverInfo: serverInfo, t: t)}\n\n"
      "$portalPreviewModal\n\n"
      "$portalScript\n"
      "    </script>\n"
      "</body>\n"
      "</html>\n";
}
