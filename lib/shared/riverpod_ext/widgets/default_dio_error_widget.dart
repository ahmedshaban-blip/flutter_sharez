import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/translation_pod.dart';

/// Turns a DioException into something a person can read.
class DefaultDioErrorWidget extends ConsumerWidget {
  const DefaultDioErrorWidget({
    required this.dioError,
    super.key,
  });
  final DioException dioError;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    String message = '';
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
        message = t.errorTimeout;
        break;
      case DioExceptionType.sendTimeout:
        message = t.errorServerUnreachable;
        break;
      case DioExceptionType.receiveTimeout:
        message = t.errorInternetReliability;
        break;
      case DioExceptionType.badCertificate:
        message = t.errorCertificate;
        break;
      case DioExceptionType.badResponse:
        message = t.errorSomethingWrong;
        break;
      case DioExceptionType.cancel:
        message = t.errorRequestCancelled;
        break;
      case DioExceptionType.connectionError:
        message = t.errorServerUnreachable;
        break;
      case DioExceptionType.unknown:
        message = t.errorCheckInternet;
        break;
    }
    return Flexible(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          message,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}
