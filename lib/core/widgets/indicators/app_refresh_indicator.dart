import 'package:flutter/material.dart';

class AppRefreshIndicator extends StatelessWidget {
  final RefreshCallback onRefresh;
  final Widget child;
  const AppRefreshIndicator({
    required this.onRefresh,
    required this.child,
    super.key,
  });

  @override
  Widget build(BuildContext context) => RefreshIndicator.adaptive(
    triggerMode: RefreshIndicatorTriggerMode.anywhere,
    onRefresh: onRefresh,
    child: LayoutBuilder(
      builder:
          (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
                minWidth: constraints.maxWidth,
              ),
              child: child,
            ),
          ),
    ),
  );
}
