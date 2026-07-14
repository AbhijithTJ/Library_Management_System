import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/book.dart';

class StatusChip extends StatelessWidget {
  final BookStatus status;

  const StatusChip({super.key, required this.status});

  Color _getStatusColor() {
    switch (status) {
      case BookStatus.available:
        return AppColors.statusAvailable;
      case BookStatus.borrowed:
        return AppColors.statusBorrowed;
      case BookStatus.reserved:
        return AppColors.statusReserved;
      case BookStatus.overdue:
        return AppColors.statusOverdue;
    }
  }

  String _getStatusText() {
    switch (status) {
      case BookStatus.available:
        return 'Available';
      case BookStatus.borrowed:
        return 'Borrowed';
      case BookStatus.reserved:
        return 'Reserved';
      case BookStatus.overdue:
        return 'Overdue';
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getStatusColor();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Text(
        _getStatusText(),
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
