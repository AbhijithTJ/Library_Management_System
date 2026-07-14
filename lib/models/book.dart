enum BookStatus { available, borrowed, reserved, overdue }

class Book {
  final String id;
  final String title;
  final String author;
  final String category;
  final String publisher;
  final String language;
  final int pages;
  final String edition;
  final String rack;
  final String shelf;
  final String bookNumber;
  final String coverImage;
  final BookStatus status;
  final String description;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.publisher,
    required this.language,
    required this.pages,
    required this.edition,
    required this.rack,
    required this.shelf,
    required this.bookNumber,
    required this.coverImage,
    required this.status,
    required this.description,
  });
}

final List<Book> mockBooks = [
  const Book(
    id: 'b1',
    title: 'The Design of Everyday Things',
    author: 'Don Norman',
    category: 'Design',
    publisher: 'Basic Books',
    language: 'English',
    pages: 368,
    edition: 'Revised',
    rack: 'R-01',
    shelf: 'S-03',
    bookNumber: 'BK-1001',
    coverImage: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?auto=format&fit=crop&q=80&w=600',
    status: BookStatus.available,
    description: 'Even the smartest among us can feel inept as we fail to figure out which light switch or oven burner to turn on...',
  ),
  const Book(
    id: 'b2',
    title: 'Clean Architecture',
    author: 'Robert C. Martin',
    category: 'Computer Science',
    publisher: 'Prentice Hall',
    language: 'English',
    pages: 432,
    edition: '1st',
    rack: 'R-02',
    shelf: 'S-01',
    bookNumber: 'BK-1002',
    coverImage: 'https://images.unsplash.com/photo-1532012197267-da84d127e765?auto=format&fit=crop&q=80&w=600',
    status: BookStatus.borrowed,
    description: 'By applying universal rules of software architecture, you can dramatically improve developer productivity...',
  ),
  const Book(
    id: 'b3',
    title: 'Sapiens: A Brief History of Humankind',
    author: 'Yuval Noah Harari',
    category: 'History',
    publisher: 'Harper',
    language: 'English',
    pages: 464,
    edition: '1st',
    rack: 'R-05',
    shelf: 'S-02',
    bookNumber: 'BK-1003',
    coverImage: 'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?auto=format&fit=crop&q=80&w=600',
    status: BookStatus.reserved,
    description: 'Earth is 4.5 billion years old. In just a fraction of that time, one species among countless others has conquered it...',
  ),
  const Book(
    id: 'b4',
    title: 'Atomic Habits',
    author: 'James Clear',
    category: 'Self Help',
    publisher: 'Penguin',
    language: 'English',
    pages: 320,
    edition: '1st',
    rack: 'R-03',
    shelf: 'S-04',
    bookNumber: 'BK-1004',
    coverImage: 'https://images.unsplash.com/photo-1589998059171-988d887df646?auto=format&fit=crop&q=80&w=600',
    status: BookStatus.overdue,
    description: 'No matter your goals, Atomic Habits offers a proven framework for improving--every day...',
  ),
];
