import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../models/book.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final _formKey = GlobalKey<FormState>();
  
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _categoryController = TextEditingController();
  final _publisherController = TextEditingController();
  final _pagesController = TextEditingController();
  final _languageController = TextEditingController();
  final _rackController = TextEditingController();
  final _shelfController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  bool _isLoading = false;
  File? _selectedImage;

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _categoryController.dispose();
    _publisherController.dispose();
    _pagesController.dispose();
    _languageController.dispose();
    _rackController.dispose();
    _shelfController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  void _handleAddBook() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      
      // Simulate network request
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          setState(() => _isLoading = false);
          
          final newBook = Book(
            id: 'b${mockBooks.length + 1}',
            title: _titleController.text,
            author: _authorController.text,
            category: _categoryController.text,
            publisher: _publisherController.text,
            language: _languageController.text,
            pages: int.tryParse(_pagesController.text) ?? 0,
            edition: '1st', // default for now
            rack: _rackController.text,
            shelf: _shelfController.text,
            bookNumber: 'BK-${DateTime.now().year}${(mockBooks.length + 1).toString().padLeft(3, '0')}',
            coverImage: _selectedImage?.path ?? '',
            status: BookStatus.available,
            description: _descriptionController.text,
          );
          
          mockBooks.add(newBook);
          
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Book added successfully!')),
          );
          context.pop(true);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Add Book'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCoverUploader(),
              const SizedBox(height: 32),
              const Text(
                'Book Details',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 24),
              CustomTextField(
                controller: _titleController,
                labelText: 'Book Title',
                hintText: 'Enter title',
                prefixIcon: Icons.menu_book_rounded,
                validator: (value) => value == null || value.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _authorController,
                labelText: 'Author',
                hintText: 'Enter author name',
                prefixIcon: Icons.person_outline_rounded,
                validator: (value) => value == null || value.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: _categoryController,
                      labelText: 'Category',
                      hintText: 'e.g., Sci-Fi',
                      prefixIcon: Icons.category_outlined,
                      validator: (value) => value == null || value.isEmpty ? 'Required' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomTextField(
                      controller: _pagesController,
                      labelText: 'Pages',
                      hintText: 'e.g., 350',
                      prefixIcon: Icons.format_list_numbered_rounded,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: _rackController,
                      labelText: 'Rack',
                      hintText: 'e.g., R-01',
                      prefixIcon: Icons.shelves,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomTextField(
                      controller: _shelfController,
                      labelText: 'Shelf',
                      hintText: 'e.g., S-03',
                      prefixIcon: Icons.shelves,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _publisherController,
                labelText: 'Publisher',
                hintText: 'Enter publisher',
                prefixIcon: Icons.business_rounded,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _languageController,
                labelText: 'Language',
                hintText: 'e.g., English',
                prefixIcon: Icons.language_rounded,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _descriptionController,
                labelText: 'Description',
                hintText: 'Brief summary of the book...',
                prefixIcon: Icons.description_outlined,
                maxLines: 3,
              ),
              const SizedBox(height: 32),
              CustomButton(
                text: 'Add Book to Inventory',
                onPressed: _handleAddBook,
                isLoading: _isLoading,
                icon: Icons.check_circle_outline_rounded,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCoverUploader() {
    return Center(
      child: GestureDetector(
        onTap: _pickImage,
        child: Container(
          width: 140,
          height: 200,
          decoration: BoxDecoration(
            color: _selectedImage == null ? AppColors.primary.withValues(alpha: 0.1) : null,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.primary, width: 2),
            image: _selectedImage != null
                ? DecorationImage(
                    image: FileImage(_selectedImage!),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: _selectedImage == null
              ? const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_photo_alternate_rounded, size: 40, color: AppColors.primary),
                    SizedBox(height: 8),
                    Text(
                      'Upload Cover',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                )
              : null,
        ),
      ),
    );
  }
}
