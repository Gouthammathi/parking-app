import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../config/app_colors.dart';

class ManageSpotsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Parking Spots'),
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: 10,
        itemBuilder: (context, index) {
          return _ParkingSpotCard(
            spotName: 'Parking Spot ${index + 1}',
            location: '${index + 1}23 Main Street',
            totalSpots: 50,
            availableSpots: 20 + index,
            pricePerHour: 5 + index,
            status: index % 3 == 0 ? 'Active' : 'Active',
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.push('/vendor/add-spot');
        },
        icon: Icon(Icons.add),
        label: Text('Add Spot'),
      ),
    );
  }
}

class _ParkingSpotCard extends StatelessWidget {
  final String spotName;
  final String location;
  final int totalSpots;
  final int availableSpots;
  final int pricePerHour;
  final String status;

  const _ParkingSpotCard({
    required this.spotName,
    required this.location,
    required this.totalSpots,
    required this.availableSpots,
    required this.pricePerHour,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    spotName,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: AppColors.success,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 8),
            
            Row(
              children: [
                Icon(Icons.location_on, size: 16, color: AppColors.textSecondary),
                SizedBox(width: 4),
                Expanded(
                  child: Text(
                    location,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 12),
            
            Row(
              children: [
                Expanded(
                  child: _InfoChip(
                    icon: Icons.local_parking,
                    label: '$availableSpots/$totalSpots Available',
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: _InfoChip(
                    icon: Icons.attach_money,
                    label: '\$$pricePerHour/hr',
                  ),
                ),
              ],
            ),
            
            Divider(height: 24),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.edit, size: 18),
                  label: Text('Edit'),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.visibility, size: 18),
                  label: Text('View'),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.analytics, size: 18),
                  label: Text('Stats'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.primary),
          SizedBox(width: 6),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

