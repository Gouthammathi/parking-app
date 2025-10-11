import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../config/app_colors.dart';
import '../../../services/fcm_service.dart';

class NotificationTestScreen extends StatefulWidget {
  @override
  State<NotificationTestScreen> createState() => _NotificationTestScreenState();
}

class _NotificationTestScreenState extends State<NotificationTestScreen> {
  String? _fcmToken;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFCMToken();
  }

  Future<void> _loadFCMToken() async {
    setState(() {
      _isLoading = true;
    });

    await Future.delayed(Duration(milliseconds: 500));

    setState(() {
      _fcmToken = FCMService.fcmToken;
      _isLoading = false;
    });
  }

  void _copyToken() {
    if (_fcmToken != null) {
      Clipboard.setData(ClipboardData(text: _fcmToken!));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('FCM Token copied to clipboard!'),
          backgroundColor: AppColors.success,
        ),
      );
    }
  }

  Future<void> _refreshToken() async {
    setState(() {
      _isLoading = true;
    });

    await FCMService.initialize();
    await _loadFCMToken();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Push Notifications'),
        actions: [
          IconButton(icon: Icon(Icons.refresh), onPressed: _refreshToken),
        ],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status Card
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(
                            Icons.notifications_active,
                            color: AppColors.success,
                            size: 40,
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'FCM Status',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                SizedBox(height: 4),
                                Text(
                                  _fcmToken != null ? 'Active' : 'Inactive',
                                  style: TextStyle(
                                    color: _fcmToken != null
                                        ? AppColors.success
                                        : AppColors.error,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 24),

                  // FCM Token Card
                  Text(
                    'FCM Token',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Device Token:',
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              IconButton(
                                icon: Icon(Icons.copy, size: 20),
                                onPressed: _copyToken,
                                tooltip: 'Copy Token',
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          Container(
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: SelectableText(
                              _fcmToken ?? 'Token not available',
                              style: TextStyle(
                                fontSize: 12,
                                fontFamily: 'monospace',
                                color: _fcmToken != null
                                    ? AppColors.textPrimary
                                    : AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 24),

                  // Topic Subscription
                  Text(
                    'Topic Subscriptions',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _TopicTile(
                            topic: 'general',
                            description: 'General announcements',
                          ),
                          Divider(),
                          _TopicTile(
                            topic: 'bookings',
                            description: 'Booking updates',
                          ),
                          Divider(),
                          _TopicTile(
                            topic: 'promotions',
                            description: 'Special offers and promotions',
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 24),

                  // Instructions
                  Text(
                    'How to Test',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: 12),
                  Card(
                    color: AppColors.info.withOpacity(0.1),
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _InstructionStep(
                            number: '1',
                            text: 'Copy the FCM token above',
                          ),
                          SizedBox(height: 8),
                          _InstructionStep(
                            number: '2',
                            text: 'Go to Firebase Console → Cloud Messaging',
                          ),
                          SizedBox(height: 8),
                          _InstructionStep(
                            number: '3',
                            text: 'Create a new notification campaign',
                          ),
                          SizedBox(height: 8),
                          _InstructionStep(
                            number: '4',
                            text: 'Paste token in "Send test message"',
                          ),
                          SizedBox(height: 8),
                          _InstructionStep(
                            number: '5',
                            text: 'Send and check your device!',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class _TopicTile extends StatefulWidget {
  final String topic;
  final String description;

  const _TopicTile({required this.topic, required this.description});

  @override
  State<_TopicTile> createState() => _TopicTileState();
}

class _TopicTileState extends State<_TopicTile> {
  bool _isSubscribed = false;
  bool _isLoading = false;

  Future<void> _toggleSubscription() async {
    setState(() {
      _isLoading = true;
    });

    try {
      if (_isSubscribed) {
        await FCMService.unsubscribeFromTopic(widget.topic);
      } else {
        await FCMService.subscribeToTopic(widget.topic);
      }

      setState(() {
        _isSubscribed = !_isSubscribed;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update subscription'),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(widget.topic),
      subtitle: Text(widget.description),
      trailing: _isLoading
          ? SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Switch(
              value: _isSubscribed,
              onChanged: (value) => _toggleSubscription(),
              activeColor: AppColors.primary,
            ),
    );
  }
}

class _InstructionStep extends StatelessWidget {
  final String number;
  final String text;

  const _InstructionStep({required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              number,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(child: Text(text, style: TextStyle(fontSize: 14))),
      ],
    );
  }
}
