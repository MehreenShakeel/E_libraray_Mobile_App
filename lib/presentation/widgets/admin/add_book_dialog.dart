import 'package:flutter/material.dart';
import '../../../data/models/book_model.dart';
import '../../../core/constants/app_constants.dart';

class AddBookDialog extends StatefulWidget {
  final Function(Book) onAddBook;

  const AddBookDialog({Key? key, required this.onAddBook}) : super(key: key);

  @override
  _AddBookDialogState createState() => _AddBookDialogState();
}

class _AddBookDialogState extends State<AddBookDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _summaryController = TextEditingController();
  final _categoryController = TextEditingController();
  String _selectedCover = AppConstants.coverEmojis.first;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add New Book',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 24),

              // Cover Selection
              Text('Book Cover', style: TextStyle(fontWeight: FontWeight.w500)),
              SizedBox(height: 8),
              SizedBox(
                height: 60,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: AppConstants.coverEmojis.length,
                  itemBuilder: (context, index) {
                    final emoji = AppConstants.coverEmojis[index];
                    return GestureDetector(
                      onTap: () => setState(() => _selectedCover = emoji),
                      child: Container(
                        width: 50,
                        height: 50,
                        margin: EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          color: _selectedCover == emoji ? Colors.deepPurple[50] : Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                          border: _selectedCover == emoji ? Border.all(color: Colors.deepPurple, width: 2) : null,
                        ),
                        child: Center(
                          child: Text(
                            emoji,
                            style: TextStyle(fontSize: 20),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 16),

              // Form Fields
              _buildTextField(_titleController, 'Book Title', Icons.title),
              SizedBox(height: 16),
              _buildTextField(_authorController, 'Author', Icons.person),
              SizedBox(height: 16),
              _buildTextField(_categoryController, 'Category', Icons.category),
              SizedBox(height: 16),
              _buildTextField(_summaryController, 'Summary', Icons.description, maxLines: 3),
              SizedBox(height: 32),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text('Cancel'),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _addBook,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text('Add Book'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon, {int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      maxLines: maxLines,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $label';
        }
        return null;
      },
    );
  }

  void _addBook() {
    if (_formKey.currentState!.validate()) {
      final newBook = Book(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text,
        author: _authorController.text,
        coverUrl: _selectedCover,
        summary: _summaryController.text,
        category: _categoryController.text,
        rating: 4.0,
      );

      widget.onAddBook(newBook);
      Navigator.pop(context);
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Book added successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }
}