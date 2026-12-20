import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

/// Turns a DioException into something a person can read.
class DefaultDioErrorWidget extends StatelessWidget {
  const DefaultDioErrorWidget({
    required this.dioError,
    super.key,
  });
  final DioException dioError;

  @override
  Widget build(BuildContext context) {
    String message = '';
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
        message = 'Connection Timeout Error';
        break;
      case DioExceptionType.sendTimeout:
        message = 'Unable to connect to the server.Please try again later.';
        break;
      case DioExceptionType.receiveTimeout:
        message = 'Check you internet connection reliability.';
        break;
      case DioExceptionType.badCertificate:
        message = 'Please update your OS or add certificate.';
        break;
      case DioExceptionType.badResponse:
        message = 'Something went wrong.Please try again later.';
        break;
      case DioExceptionType.cancel:
        message = 'Request Cancelled';
        break;
      case DioExceptionType.connectionError:
        message = 'Unable to connect to server.Please try again later.';
        break;
      case DioExceptionType.unknown:
        message = 'Please check your internet connection.';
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
