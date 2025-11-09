import 'package:flutter/material.dart';
import 'package:study_pal/core/services/notification_service.dart';
import 'package:timezone/data/latest_all.dart' as tz;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    tz.initializeTimeZones();
  }

  void _showNotification() async {
    final scheduleTime = DateTime.now().add(const Duration(seconds: 5));

    await NotificationService.schedule(
      id: 1,
      title: 'Studify Reminder 📚',
      body: 'This is a test notification after 5 seconds!',
      at: scheduleTime,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('✅ Notification scheduled after 5s')),
    );
  }

  void _cancelNotification() async {
    await NotificationService.cancel(1);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('❌ Notification cancelled')),
    );
  }

  void _cancelAll() async {
    await NotificationService.cancelAll();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('🧹 All notifications cleared')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Studify — Test Notifications'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton.icon(
                onPressed: _showNotification,
                icon: const Icon(Icons.notifications_active),
                label: const Text('Send Test Notification'),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _cancelNotification,
                icon: const Icon(Icons.cancel),
                label: const Text('Cancel Test Notification'),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _cancelAll,
                icon: const Icon(Icons.delete_sweep),
                label: const Text('Cancel All Notifications'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
