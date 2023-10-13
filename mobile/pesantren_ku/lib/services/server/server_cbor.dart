import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:cbor/cbor.dart';
import 'package:http/http.dart' as http;
import 'package:pesantren_ku/utils/config/config.dart';
import 'package:pesantren_ku/utils/msg_reader.dart';
import 'package:pesantren_ku/widget/toast_custom.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<Uint8List> fetchDataCbor(
  String url, {
  String? domain,
  FetchDataMethod method = FetchDataMethod.get,
  TokenLabel tokenLabel = TokenLabel.xa,
  String? tokenString,
  int timeoutInSecond = 30,
  Map<String, String> extraHeader = const <String, String>{},
  String rtoMessage = 'Request Timeout',
  String? errorMessage,
  String noConnectionMessage = 'No Connection Detected',
  bool showToastWhenRto = true,
  bool showToastWhenNoConnection = true,
  Map<String, dynamic> params = const <String, dynamic>{},
  List<String>? paramsDelete = const <String>[],
}) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final http.Client client = http.Client();
  try {
    //default header
    final Map<String, String> headers = <String, String>{
      'Accept': 'application/cbor',
      'Content-Type': 'application/cbor',
      if (tokenLabel != TokenLabel.none)tokenLabel == TokenLabel.xa ? 'XA' : 'token-id': tokenString ?? prefs.getString('token').toString(),
    };

    //adding extra header if exist
    headers.addAll(extraHeader);

    //functions to request to endpoint
    Future<http.Response> getResponse(Map<String, String>? h) async {
      if (method == FetchDataMethod.put) {
        return client.put(
          Uri.parse('${domain??Config.domain}$url'),
          headers: h ?? headers,
          body: cbor.encode(CborValue(params)),
        ).timeout(Duration(seconds: timeoutInSecond));
      } else if (method == FetchDataMethod.post) {
        return client.post(
          Uri.parse('${domain??Config.domain}$url'),
          headers: h ?? headers,
          body: cbor.encode(CborValue(params)),
        ).timeout(Duration(seconds: timeoutInSecond));
      } else if (method == FetchDataMethod.delete) {
        return client.delete(
          Uri.parse('${domain??Config.domain}$url'),
          headers: h ?? headers,
          body: cbor.encode(CborValue(paramsDelete)),
        ).timeout(Duration(seconds: timeoutInSecond));
      } else {
        return client.get(
          Uri.parse('${domain??Config.domain}$url'),
          headers: h ?? headers,
        ).timeout(Duration(seconds: timeoutInSecond));
      }
    }

    // //do request to endpoint
    final http.Response response = await getResponse(null);

    /// 'statusCode' possible value
    /// 200 : sukses
    /// 400 : error
    /// >200 : error
    if (response.statusCode == 200) {
      //Close request after endpoint send callback
      client.close();
      return response.bodyBytes;
    } else {
      final Map<String, dynamic>? value = MsgReader.readReceivedData(response.bodyBytes).toJson() as Map<String, dynamic>?;
      final CborValue socketCb = CborValue(<String, dynamic>{
        'status': -1,
        'message': errorMessage ?? value!['message'],
      });
      return Uint8List.fromList(cbor.encode(socketCb));
    }
  } on TimeoutException {
    //Triggered when timeout
    if (showToastWhenRto) showToast(rtoMessage);
    final CborValue rtoCb = CborValue(<String, dynamic>{'status': -1, 'message': rtoMessage});
    return Uint8List.fromList(cbor.encode(rtoCb));
  } on SocketException {
    //Triggered hen no internet connection
    if (showToastWhenNoConnection) showToast(noConnectionMessage);
    final CborValue socketCb = CborValue(<String, dynamic>{'status': -1, 'message': noConnectionMessage});
    return Uint8List.fromList(cbor.encode(socketCb));
  }
}
