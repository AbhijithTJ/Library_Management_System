import 'dart:io';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../models/book.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/status_chip.dart';

class BookDetailsScreen extends StatelessWidget {
  final Book book;

  const BookDetailsScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: const Text('Book Details'),
            centerTitle: true,
            expandedHeight: 350.0,
            pinned: true,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Blurred background for premium effect
                  Image.network(
                    book.coverImage,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    color: AppColors.primary.withValues(alpha: 0.85),
                  ),
                  // Centered book cover with Hero animation
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 60.0),
                      child: Hero(
                        tag: 'book_cover_${book.id}',
                        child: Container(
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.3),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              height: 220,
                              width: 150,
                              color: AppColors.primary.withValues(alpha: 0.1),
                              child: book.coverImage.isEmpty
                                  ? const Icon(Icons.menu_book_rounded, size: 60, color: AppColors.primary)
                                  : (book.coverImage.startsWith('http')
                                      ? Image.network(
                                          book.coverImage,
                                          height: 220,
                                          width: 150,
                                          fit: BoxFit.cover,
                                        )
                                      : Image.file(
                                          File(book.coverImage),
                                          height: 220,
                                          width: 150,
                                          fit: BoxFit.cover,
                                        )),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              transform: Matrix4.translationValues(0.0, -32.0, 0.0),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 18),
                    Text(
                      book.title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'by ${book.author}',
                          style: const TextStyle(
                            fontSize: 16,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        StatusChip(status: book.status),
                      ],
                    ),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildInfoColumn('Rating', '4.8', Icons.star_rounded, AppColors.warning),
                        _buildInfoColumn('Pages', book.pages.toString(), Icons.book_rounded, AppColors.primary),
                        _buildInfoColumn('Language', book.language, Icons.language_rounded, AppColors.secondary),
                      ],
                    ),
                    const SizedBox(height: 32),
                    const Text(
                      'Synopsis',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      book.description,
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondary,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 32),
                    const Text(
                      'Details',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Column(
                        children: [
                          _buildDetailRow('Publisher', book.publisher),
                          const Divider(height: 24),
                          _buildDetailRow('Category', book.category),
                          const Divider(height: 24),
                          _buildDetailRow('Shelf Location', '\${book.rack} - \${book.shelf}'),
                          const Divider(height: 24),
                          _buildDetailRow('ISBN / Book No.', book.bookNumber),
                        ],
                      ),
                    ),
                    const SizedBox(height: 48),
                    if (book.status == BookStatus.available)
                      CustomButton(
                        text: 'Borrow Book',
                        onPressed: () {},
                        icon: Icons.bookmark_add_rounded,
                      )
                    else
                      CustomButton(
                        text: 'Reserve Book',
                        onPressed: () {},
                        isPrimary: false,
                        icon: Icons.notifications_active_rounded,
                      ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoColumn(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
