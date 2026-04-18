import 'package:flutter/material.dart';
import '../../../core/utils/network_utils.dart';
import '../../../core/utils/error_dialog.dart';

class NetworkChecker extends StatefulWidget {
  final Widget child;

  const NetworkChecker({super.key, required this.child});

  @override
  State<NetworkChecker> createState() => _NetworkCheckerState();
}

class _NetworkCheckerState extends State<NetworkChecker> {
  bool _isChecking = true;
  bool _hasInternet = false;

  @override
  void initState() {
    super.initState();
    _checkConnection();
  }

  Future<void> _checkConnection() async {
    setState(() => _isChecking = true);
    final hasInternet = await NetworkUtils.hasInternetConnection();
    setState(() {
      _hasInternet = hasInternet;
      _isChecking = false;
    });

    if (!hasInternet && mounted) {
      ErrorDialog.showNoInternet(context, _checkConnection);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isChecking) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return widget.child;
  }
}
