import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/services.dart';

import '../widgets/session_summary_card.dart';

class CalendarUpload {
  Future<void> send(SessionSummary s, Uint8List png) async {
    final token = await const MethodChannel('workout/calendar').invokeMethod<String>('authorize');
    if (token == null || token.isEmpty) throw StateError('Authorization required');
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
    final id = 'abc${s.begin.millisecondsSinceEpoch}';
    const events = '/calendar/v3/calendars/primary/events';

    Future<Map<String, dynamic>> request(String path, {Object? data, String? boundary}) async {
      final req = await client.openUrl(data == null ? 'GET' : 'POST', Uri.parse('https://www.googleapis.com$path'));
      req.followRedirects = false;
      req.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
      if (boundary != null) {
        req.headers.set('Content-Type', 'multipart/related; boundary=$boundary');
        req.add(
          utf8.encode(
            '--$boundary\r\nContent-Type: application/json; charset=UTF-8\r\n\r\n${jsonEncode(data)}\r\n--$boundary\r\nContent-Type: image/png\r\n\r\n',
          ),
        );
        req.add(png);
        req.add(utf8.encode('\r\n--$boundary--\r\n'));
      } else if (data != null) {
        req.headers.contentType = ContentType.json;
        req.add(utf8.encode(jsonEncode(data)));
      }
      final res = await req.close();
      final body = await utf8.decoder.bind(res).join();
      if (data == null && res.statusCode == 404) return {};
      if (res.statusCode ~/ 100 != 2) throw HttpException('Google returned ${res.statusCode}');
      return jsonDecode(body) as Map<String, dynamic>;
    }

    Future<void> export() async {
      final previous = await request('$events/$id');
      if (previous.isNotEmpty) {
        if (previous['status'] != 'cancelled' && (previous['attachments'] as List?)?.isNotEmpty == true) return;
        throw StateError('Existing event');
      }
      final query = Uri.encodeQueryComponent("trashed=false and appProperties has { key='workout' and value='$id' }");
      final files = await request('/drive/v3/files?q=$query&fields=files(id,webViewLink)');
      final file =
          (files['files'] as List).firstOrNull ??
          await request(
            '/upload/drive/v3/files?uploadType=multipart&fields=id,webViewLink',
            data: {
              'name': s.fileName,
              'mimeType': 'image/png',
              'appProperties': {'workout': id},
            },
            boundary: 'workout${Random.secure().nextInt(1 << 30)}',
          );
      final link = file['webViewLink'] as String;
      final event = await request(
        '$events?supportsAttachments=true',
        data: {
          'id': id,
          'summary': s.calendarTitle,
          'description': s.calendarDetails,
          'location': 'Gym',
          'start': {'dateTime': s.begin.toUtc().toIso8601String()},
          'end': {'dateTime': s.end.toUtc().toIso8601String()},
          'attachments': [
            {'fileUrl': link, 'title': s.fileName, 'mimeType': 'image/png'},
          ],
        },
      );
      if ((event['attachments'] as List?)?.any((a) => a['fileId'] == file['id'] || a['fileUrl'] == link) != true) {
        throw StateError('Attachment missing');
      }
    }

    try {
      await export().timeout(const Duration(seconds: 75));
    } finally {
      client.close(force: true);
    }
  }
}
