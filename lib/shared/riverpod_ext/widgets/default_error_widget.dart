import 'package:flutter/material.dart';
import 'package:flutter_sharez/shared/riverpod_ext/widgets/error_text_widget.dart';
import 'package:flutter_sharez/shared/widget/try_again_button.dart';

/// What a screen shows when its value failed: the message, and a way to try
/// again.
class DefaultErrorWidget extends StatelessWidget {
  const DefaultErrorWidget({
    required this.error,
    required this.stackTrace,
    required this.onRetry,
    required this.isLinear,
    required this.includedefaultDioErrorMessage,
    super.key,
  });
  final Object error;
  final StackTrace stackTrace;
  final VoidCallback? onRetry;
  final bool isLinear;
  final bool includedefaultDioErrorMessage;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: isLinear
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ErrorTextWidget(
                  error: error,
                  includedefaultDioErrorMessage: includedefaultDioErrorMessage,
                ),
                if (onRetry != null)
                  Flexible(child: TryAgainButton(onRetry: onRetry!))
                else
                  const Flexible(child: TryAgainLaterText()),
              ],
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: CircleAvatar(
                    radius: 32,
                    backgroundColor: Colors.red.withValues(alpha: 0.1),
                    child: const Icon(
                      Icons.close,
                      color: Colors.red,
                    ),
                  ),
                ),
                const Flexible(
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Something went wrong! ',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),
                ErrorTextWidget(
                  error: error,
                  includedefaultDioErrorMessage: includedefaultDioErrorMessage,
                ),
                if (onRetry != null)
                  Flexible(child: TryAgainButton(onRetry: onRetry!))
                else
                  const Flexible(child: TryAgainLaterText()),
              ],
            ),
    );
  }
}
