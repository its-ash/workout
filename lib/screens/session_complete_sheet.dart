import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../platform/calendar_upload.dart';
import '../platform/health.dart';
import 'package:flutter/rendering.dart';
import 'package:theme/theme.dart';

import '../platform/platform_channel.dart';
import '../widgets/session_summary_card.dart';

class SessionCompleteSheet extends StatefulWidget {
  const SessionCompleteSheet({super.key, required this.summary, required this.platform, this.exportOnOpen = true});

  final SessionSummary summary;
  final WorkoutPlatform platform;
  final bool exportOnOpen;

  static Future<void> show(BuildContext context, SessionSummary summary, WorkoutPlatform platform) =>
      UiSheet.show<void>(
        context,
        title: 'Workout complete',
        subtitle: '${summary.session.title} · ${summaryDuration(summary.seconds)}',
        expand: true,
        child: SessionCompleteSheet(summary: summary, platform: platform),
      );

  @override
  State<SessionCompleteSheet> createState() => _SessionCompleteSheetState();
}

class _SessionCompleteSheetState extends State<SessionCompleteSheet> {
  final _boundary = GlobalKey();
  Uint8List? _png;
  String? _savedTo;
  bool _busy = false;
  bool _attached = false;
  String? _message;
  String? _health;
  Timer? _timer;

  Future<void> _refresh() async {
    final value = await workoutSyncStatus(widget.summary.begin);
    if (!mounted) return;
    setState(() => _health = value);
    if (value == 'Sync pending') {
      _timer = Timer(const Duration(seconds: 3), _refresh);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _refresh();
    if (widget.exportOnOpen) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _export());
    }
  }

  Future<Uint8List?> _render() async {
    if (_png != null) return _png;
    // Fonts and the card's first paint must be done before capture.
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return null;
    final ro = _boundary.currentContext?.findRenderObject();
    if (ro is! RenderRepaintBoundary) return null;
    final image = await ro.toImage(pixelRatio: 3);
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      return _png = data?.buffer.asUint8List();
    } finally {
      image.dispose();
    }
  }

  Future<void> _export({bool upload = false}) async {
    if (!mounted || _busy) return;
    setState(() {
      _busy = true;
      _message = null;
    });
    final s = widget.summary;
    try {
      final png = await _render();
      if (png == null) throw StateError('Image unavailable');
      _savedTo ??= await widget.platform.saveImage(png, s.fileName);
      if (mounted && upload) {
        await CalendarUpload().send(s, png);
        _attached = true;
      } else if (_savedTo == null) {
        _message = 'Could not save to Pictures. You can still share the image.';
      }
    } on PlatformException catch (e) {
      _message = e.code == 'cancelled'
          ? 'Google sign-in cancelled.'
          : 'Google authorization failed. Check account access or use the text draft.';
    } catch (_) {
      _message = upload ? 'Attachment unconfirmed. Check Drive and Calendar before retrying.' : 'Could not save image.';
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _draft() async {
    final s = widget.summary;
    await widget.platform.addToCalendar(
      title: s.calendarTitle,
      details: s.calendarDetails,
      location: 'Gym',
      begin: s.begin,
      end: s.end,
    );
  }

  Future<void> _share() async {
    final png = await _render();
    if (png == null) return;
    await widget.platform.shareImage(png, widget.summary.fileName);
  }

  @override
  Widget build(BuildContext context) {
    return UiColumn(
      gap: UiSpace.lg,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_health != null) Text('Health Connect · $_health'),
        if (_savedTo != null) Text('Image saved to $_savedTo'),
        if (_message != null) UiAlert(_message!, status: UiStatus.info),
        if (_busy)
          const LinearProgressIndicator()
        else if (_attached)
          const UiAlert('Image attached to your Google Calendar event.', status: UiStatus.success)
        else ...[
          const Text('Upload the PNG to Google Drive and attach it to a new event on your primary calendar.'),
          UiButton('Add to Google Calendar', icon: Icons.event_rounded, onPressed: () => _export(upload: true)),
          UiButton('Calendar draft · text only', variant: UiButtonVariant.outline, onPressed: _draft),
        ],
        if (!_busy)
          UiButton('Share image', variant: UiButtonVariant.outline, icon: Icons.share_rounded, onPressed: _share),
        Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(UiRadius.lg),
                border: Border.all(color: context.colors.border),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(UiRadius.lg),
                child: RepaintBoundary(
                  key: _boundary,
                  child: SessionSummaryCard(summary: widget.summary),
                ),
              ),
            ),
          ),
        ),
        UiButton('Done', variant: UiButtonVariant.ghost, expand: true, onPressed: () => Navigator.of(context).pop()),
      ],
    );
  }
}
