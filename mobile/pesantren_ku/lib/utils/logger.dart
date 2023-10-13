import 'dart:convert';
import 'dart:developer';

JsonEncoder encoder = const JsonEncoder.withIndent('  ');

class Logger {
  final String message;
  static final Logger _instance = Logger._('??!?*');

  factory Logger(dynamic value){
    log(encoder.convert(value));
    return _instance;
  }

  Logger._(this.message);
}
