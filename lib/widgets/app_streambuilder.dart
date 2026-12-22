import 'package:flutter/material.dart';

/// Wrapper class so I don't have to keep checking the snapshot connection state and error.
/// Returns an empty `SizedBox.shrink()` widget if the snapshot has no data
class AppStreamBuilder<T> extends StatelessWidget {
  final Stream<T> stream;
  final Widget Function(BuildContext context, T data) builder;

  const AppStreamBuilder({
    super.key,
    required this.stream,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<T>(
      stream: stream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Something went wrong: ${snapshot.error}'));
        }

        if (!snapshot.hasData) {
          return SizedBox.shrink();
        }

        return builder(context, snapshot.data as T);
      },
    );
  }
}
