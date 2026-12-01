import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';

class LogcatViewer extends StatefulWidget {
  const LogcatViewer({Key? key}) : super(key: key);

  @override
  State<LogcatViewer> createState() => _LogcatViewerState();
}

class _LogcatViewerState extends State<LogcatViewer> {
  final List<String> _logs = [];
  Process? _logcatProcess;

  static final _timeRegex = RegExp(r'^\d{2}-\d{2}\s+\d{2}:\d{2}:\d{2}\.\d{3}');
  static final _tagRegex = RegExp(r'(UpdateSDK_[^\s(:]*|HMSSDK_[^\s(:]*)');

  static const int _maxLogs = 500;

  @override
  void initState() {
    super.initState();
    _startLogcat();
  }

  Future<void> _startLogcat() async {
    if (!Platform.isAndroid) return;
    try {
      _logcatProcess = await Process.start(
        'logcat',
        ['-v', 'time', '--pid=$pid'],
      );

      _logcatProcess!.stdout
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .listen(
        (line) {
          if (_tagRegex.hasMatch(line) && mounted) {
            setState(() {
              if (_logs.length >= _maxLogs) {
                _logs.removeAt(0);
              }
              _logs.add(line);
            });
          }
        },
        onError: (_) {},
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _logs.add('Logcat unavailable: $e');
        });
      }
    }
  }

  Future<void> _clearLogs() async {
    setState(() {
      _logs.clear();
    });
    if (Platform.isAndroid) {
      try {
        await Process.run('logcat', ['-c']);
      } catch (_) {}
    }
  }

  @override
  void dispose() {
    _logcatProcess?.kill();
    super.dispose();
  }

  TextSpan _buildLogSpan(String line) {
    final isError = line.contains(' E/');
    final baseStyle = TextStyle(
      color: isError ? const Color(0xFFFF7A59) : const Color(0xFFF1F5F9),
      fontWeight: isError ? FontWeight.w600 : FontWeight.normal,
      fontFamily: 'monospace',
      fontSize: 16.0,
    );

    final children = <InlineSpan>[];
    int cursor = 0;

    // timestamp
    final timeMatch = _timeRegex.firstMatch(line);
    if (timeMatch != null) {
      children.add(
        TextSpan(
          text: timeMatch.group(0),
          style: baseStyle.copyWith(color: const Color(0xFF94A3B8)),
        ),
      );
      cursor = timeMatch.end;
    }

    // Break to a new line right before tag
    final tagMatch = _tagRegex.firstMatch(line.substring(cursor));
    if (tagMatch != null) {
      final tagStart = cursor + tagMatch.start;
      final tagEnd = cursor + tagMatch.end;
      final tag = tagMatch.group(0)!;
      final tagColor = tag.startsWith('HMSSDK_')
          ? const Color(0xFFF0E442)
          : const Color(0xFF56B4E9);

      final prefix = line.substring(cursor, tagStart).trimRight();
      if (prefix.isNotEmpty) {
        children.add(TextSpan(text: prefix));
      }
      children.add(const TextSpan(text: '\n'));

      children.add(
        TextSpan(
          text: tag,
          style: baseStyle.copyWith(
            color: tagColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
      children.add(TextSpan(text: line.substring(tagEnd)));
    } else {
      children.add(TextSpan(text: line.substring(cursor)));
    }

    return TextSpan(style: baseStyle, children: children);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black87,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
            color: Colors.black54,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Logs (${_logs.length})',
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontFamily: 'monospace',
                    fontSize: 12.0,
                  ),
                ),
                TextButton.icon(
                  onPressed: _logs.isEmpty ? null : _clearLogs,
                  icon: const Icon(Icons.delete_outline, size: 16.0),
                  label: const Text('Clear'),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF56B4E9),
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              reverse: true,
              padding: EdgeInsets.fromLTRB(
                12.0,
                12.0,
                12.0,
                12.0 + MediaQuery.of(context).padding.bottom,
              ),
              itemCount: _logs.length,
              itemBuilder: (context, index) {
                final log = _logs[_logs.length - 1 - index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text.rich(_buildLogSpan(log)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
