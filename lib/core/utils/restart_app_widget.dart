import 'package:flutter/material.dart';

class RestartWidget extends StatefulWidget {
  final Widget child;

  const RestartWidget({Key? key, required this.child}) : super(key: key);

  /// Wait until the new home route has a Scaffold before showing its message.
  static Widget home(Widget child) => Builder(
    builder: (context) {
      final state = context.findAncestorStateOfType<_RestartWidgetState>();
      final message = state?._message;
      if (state != null && message != null) {
        state._message = null;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(message)));
          }
        });
      }
      return child;
    },
  );

  static void restartApp(BuildContext context, {String? message}) {
    final state = context.findAncestorStateOfType<_RestartWidgetState>();
    state?.restartApp(message);
  }

  @override
  _RestartWidgetState createState() => _RestartWidgetState();
}

class _RestartWidgetState extends State<RestartWidget> {
  Key key = UniqueKey();

  String? _message;

  void restartApp(String? message) {
    setState(() {
      _message = message;
      key = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    return KeyedSubtree(key: key, child: widget.child);
  }
}
