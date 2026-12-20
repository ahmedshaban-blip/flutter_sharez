import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sharez/shared/riverpod_ext/widgets/default_dio_error_widget.dart';

/// A single line of error text, for errors shown inside a smaller surface.
class ErrorTextWidget extends StatelessWidget {
  const ErrorTextWidget({
    required this.error,
    required this.includedefaultDioErrorMessage,
    super.key,
  });
  final Object error;
  final bool includedefaultDioErrorMessage;

  @override
  Widget build(BuildContext context) {
    if (includedefaultDioErrorMessage && error is DioException) {
      return DefaultDioErrorWidget(
        dioError: error as DioException,
      );
    }
    return Flexible(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Text(
          error.toString(),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}
