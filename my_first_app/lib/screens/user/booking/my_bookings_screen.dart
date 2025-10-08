import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';

class MyBookingsScreen extends StatefulWidget {
  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Bookings'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primary,
          tabs: [
            Tab(text: 'Active'),
            Tab(text: 'Upcoming'),
            Tab(text: 'History'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildBookingList('active'),
          _buildBookingList('upcoming'),
          _buildBookingList('history'),
        ],
      ),
    );
  }

  Widget _buildBookingList(String type) {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: 5,
      itemBuilder: (context, index) {
        return _BookingCard(
          parkingName: 'Downtown Parking ${index + 1}',
          address: '123 Main Street, City',
          date: 'Oct ${8 + index}, 2025',
          time: '10:00 AM - 12:00 PM',
          price: '\$10',
          status: type,
        );
      },
    );
  }
}

class _BookingCard extends StatelessWidget {
  final String parkingName;
  final String address;
  final String date;
  final String time;
  final String price;
  final String status;

  const _BookingCard({
    required this.parkingName,
    required this.address,
    required this.date,
    required this.time,
    required this.price,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    parkingName,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                _getStatusBadge(),
              ],
            ),
            
            SizedBox(height: 8),
            
            // Address
            Row(
              children: [
                Icon(Icons.location_on, size: 16, color: AppColors.textSecondary),
                SizedBox(width: 4),
                Expanded(
                  child: Text(
                    address,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 12),
            
            // Date and time
            Row(
              children: [
                Icon(Icons.calendar_today, size: 16, color: AppColors.textSecondary),
                SizedBox(width: 4),
                Text(date, style: Theme.of(context).textTheme.bodyMedium),
                SizedBox(width: 16),
                Icon(Icons.access_time, size: 16, color: AppColors.textSecondary),
                SizedBox(width: 4),
                Text(time, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
            
            Divider(height: 24),
            
            // Footer with price and actions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Amount',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      price,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    if (status == 'active') ...[
                      OutlinedButton(
                        onPressed: () {},
                        child: Text('Extend'),
                      ),
                      SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {},
                        child: Text('End Now'),
                      ),
                    ] else if (status == 'upcoming') ...[
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.error,
                          side: BorderSide(color: AppColors.error),
                        ),
                        child: Text('Cancel'),
                      ),
                      SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {},
                        child: Text('Modify'),
                      ),
                    ] else ...[
                      OutlinedButton(
                        onPressed: () {},
                        child: Text('Book Again'),
                      ),
                      SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {},
                        child: Text('Receipt'),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _getStatusBadge() {
    Color color;
    String label;
    
    switch (status) {
      case 'active':
        color = AppColors.success;
        label = 'Active';
        break;
      case 'upcoming':
        color = AppColors.info;
        label = 'Upcoming';
        break;
      default:
        color = AppColors.textSecondary;
        label = 'Completed';
    }
    
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

