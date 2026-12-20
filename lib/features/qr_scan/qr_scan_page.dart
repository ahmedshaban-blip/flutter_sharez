import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/qr_scan/view/widgets/scan_frame.dart';
import 'package:flutter_sharez/features/qr_scan/view/widgets/scan_hint.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:vibration/vibration.dart';

@RoutePage(
  deferredLoading: true,
)
class QrScanPage extends ConsumerStatefulWidget {
  const QrScanPage({super.key});

  @override
  ConsumerState<QrScanPage> createState() => _QrScanPageState();
}

class _QrScanPageState extends ConsumerState<QrScanPage> {
  final MobileScannerController controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
  );
  bool _found = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_found) return;
    for (final barcode in capture.barcodes) {
      final value = barcode.rawValue;
      if (value != null && value.startsWith('fshare:')) {
        setState(() => _found = true);
        // Haptic locking feedback
        if (await Vibration.hasVibrator() == true) {
          Vibration.vibrate(duration: 100);
        }

        if (mounted) {
          context.router.maybePop(value);
        }
        break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          MobileScanner(controller: controller, onDetect: _onDetect),
          ScanFrame(
            color: theme.colorScheme.primary,
            found: _found,
          ),
          Positioned(
            bottom: 80,
            left: 0,
            right: 0,
            child: ScanHint(found: _found),
          ),
          Positioned(
            top: 60,
            right: 20,
            child: ShadButton.ghost(
              child: const Icon(LucideIcons.x, color: Colors.white, size: 28),
              onPressed: () => context.router.maybePop(),
            ),
          ),
        ],
      ),
    );
  }
}
