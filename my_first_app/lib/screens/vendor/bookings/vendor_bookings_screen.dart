import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';

class VendorBookingsScreen extends StatefulWidget {
  @override
  State<VendorBookingsScreen> createState() => _VendorBookingsScreenState();
}

class _VendorBookingsScreenState extends State<VendorBookingsScreen>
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
        title: Text('Bookings'),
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
      itemCount: 8,
      itemBuilder: (context, index) {
        return _VendorBookingCard(
          customerName: 'Customer ${index + 1}',
          vehicleNumber: 'ABC ${1000 + index}',
          spotName: 'Spot ${index + 1}A',
          date: 'Oct ${8 + index}, 2025',
          time: '10:00 AM - 12:00 PM',
          price: '\$${10 + index * 2}',
          status: type,
        );
      },
    );
  }
}

class _VendorBookingCard extends StatelessWidget {
  final String customerName;
  final String vehicleNumber;
  final String spotName;
  final String date;
  final String time;
  final String price;
  final String status;

  const _VendorBookingCard({
    required this.customerName,
    required this.vehicleNumber,
    required this.spotName,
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
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        customerName,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Vehicle: $vehicleNumber',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                _getStatusBadge(),
              ],
            ),
            
            SizedBox(height: 12),
            
            // Spot info
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.local_parking, color: AppColors.primary),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          spotName,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        SizedBox(height: 4),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.calendar_today, size: 14, color: AppColors.textSecondary),
                                SizedBox(width: 4),
                                Text(date, style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.access_time, size: 14, color: AppColors.textSecondary),
                                SizedBox(width: 4),
                                Text(time, style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            Divider(height: 24),
            
            // Footer
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Earning',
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
                ),
                if (status == 'active')
                  Flexible(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                      child: Text('Contact', maxLines: 1),
                    ),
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

