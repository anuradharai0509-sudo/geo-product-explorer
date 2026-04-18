import 'package:flutter/material.dart';

class ErrorStateWidget extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onRetry;

  const ErrorStateWidget({
    super.key,
    required this.title,
    required this.message,
    required this.icon,
    this.iconColor = Colors.red,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 64, color: iconColor),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              message,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // Predefined error states
  static Widget noInternet(VoidCallback onRetry) {
    return ErrorStateWidget(
      title: 'No Internet Connection',
      message: 'Please check your internet connection and try again.',
      icon: Icons.wifi_off,
      iconColor: Colors.red,
      onRetry: onRetry,
    );
  }

  static Widget timeout(VoidCallback onRetry) {
    return ErrorStateWidget(
      title: 'Request Timeout',
      message: 'The request took too long to complete. Please try again.',
      icon: Icons.access_time,
      iconColor: Colors.orange,
      onRetry: onRetry,
    );
  }

  static Widget apiError(VoidCallback onRetry) {
    return ErrorStateWidget(
      title: 'Something Went Wrong',
      message: 'Unable to fetch data. Please try again.',
      icon: Icons.error_outline,
      iconColor: Colors.red,
      onRetry: onRetry,
    );
  }

  static Widget locationDisabled() {
    return const ErrorStateWidget(
      title: 'Location Disabled',
      message: 'Please enable location services to use this feature.',
      icon: Icons.location_off,
      iconColor: Colors.orange,
    );
  }
}
