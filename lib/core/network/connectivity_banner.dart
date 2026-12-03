import 'dart:async';

import 'package:flutter/material.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

/// Wraps [child] and slides down a thin "You're offline" strip whenever the
/// shared [InternetConnection] checker reports no connectivity.
///
/// Every use case already degrades gracefully to a NetworkFailure when
/// offline (see NetworkInfo), so this is purely a UX nicety — it tells the
/// user why actions are failing before they try one, instead of after.
class ConnectivityBanner extends StatefulWidget {
  final Widget child;
  final InternetConnection connection;

  const ConnectivityBanner({
    super.key,
    required this.child,
    required this.connection,
  });

  @override
  State<ConnectivityBanner> createState() => _ConnectivityBannerState();
}

class _ConnectivityBannerState extends State<ConnectivityBanner> {
  StreamSubscription<InternetStatus>? _subscription;
  bool _offline = false;

  @override
  void initState() {
    super.initState();
    _subscription = widget.connection.onStatusChange.listen((status) {
      if (!mounted) return;
      setState(() => _offline = status == InternetStatus.disconnected);
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          child: _offline
              ? Material(
                  color: theme.colorScheme.errorContainer,
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 6,
                        horizontal: 12,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.cloud_off_outlined,
                            size: 16,
                            color: theme.colorScheme.onErrorContainer,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "You're offline — changes will sync when you're back",
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onErrorContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
        Expanded(child: widget.child),
      ],
    );
  }
}
