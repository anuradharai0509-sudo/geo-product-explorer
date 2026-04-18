import 'package:flutter/material.dart';

class ErrorDialog {
  static void show(
    BuildContext context, {
    required String title,
    required String message,
    required IconData icon,
    required Color iconColor,
    VoidCallback? onRetry,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Column(
          children: [
            Icon(icon, size: 64, color: iconColor),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        ),
        actions: [
          if (onRetry != null)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  onRetry();
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            )
          else
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  static void showNoInternet(BuildContext context, VoidCallback onRetry) {
    show(
      context,
      title: 'No Internet Connection',
      message: 'Please check your internet connection and try again.',
      icon: Icons.wifi_off,
      iconColor: Colors.red,
      onRetry: onRetry,
    );
  }

  static void showTimeout(BuildContext context, VoidCallback onRetry) {
    show(
      context,
      title: 'Request Timeout',
      message: 'The request took too long to complete. Please try again.',
      icon: Icons.access_time,
      iconColor: Colors.orange,
      onRetry: onRetry,
    );
  }

  static void showLocationDisabled(BuildContext context) {
    show(
      context,
      title: 'Location Disabled',
      message: 'Please enable location services to use this feature.',
      icon: Icons.location_off,
      iconColor: Colors.orange,
    );
  }

  static void showApiError(BuildContext context, VoidCallback onRetry) {
    show(
      context,
      title: 'Something Went Wrong',
      message: 'Unable to fetch data. Please try again.',
      icon: Icons.error_outline,
      iconColor: Colors.red,
      onRetry: onRetry,
    );
  }
}
