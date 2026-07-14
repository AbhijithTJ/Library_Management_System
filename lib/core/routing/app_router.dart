
import 'package:go_router/go_router.dart';
import '../../features/authentication/splash_screen.dart';
import '../../features/authentication/role_selection_screen.dart';
import '../../models/book.dart';
import '../../features/authentication/login_screen.dart';
import '../../features/dashboard/admin_dashboard_screen.dart';
import '../../features/dashboard/member_dashboard_screen.dart';
import '../../features/books/books_management_screen.dart';
import '../../features/books/book_details_screen.dart';
import '../../features/issue/issue_book_screen.dart';
import '../../features/return_book/return_book_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/authentication/sign_up_screen.dart';
import '../../features/members/members_management_screen.dart';
import '../../features/members/member_details_screen.dart';
import '../../features/members/add_member_screen.dart';
import '../../features/books/add_book_screen.dart';
import '../../features/scanner/qr_scanner_screen.dart';
import '../../features/payment/payment_screen.dart';
import '../../models/member.dart';

class AppRouter {
  static const String splash = '/';
  static const String roleSelection = '/role-selection';
  static const String login = '/login';
  static const String signUp = '/sign-up';
  static const String adminDashboard = '/admin-dashboard';
  static const String booksManagement = '/books-management';
  static const String bookDetails = '/book-details';
  static const String addBook = '/add-book';
  static const String membersManagement = '/members-management';
  static const String memberDetails = '/member-details';
  static const String addMember = '/add-member';
  static const String qrScanner = '/qr-scanner';
  static const String payment = '/payment';
  static const String issueBook = '/issue-book';
  static const String returnBook = '/return-book';
  static const String memberDashboard = '/member-dashboard';
  static const String profile = '/profile';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: roleSelection,
        builder: (context, state) => const RoleSelectionScreen(),
      ),
      GoRoute(
        path: login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: signUp,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: adminDashboard,
        builder: (context, state) => const AdminDashboardScreen(),
      ),
      GoRoute(
        path: booksManagement,
        builder: (context, state) => const BooksManagementScreen(),
      ),
      GoRoute(
        path: membersManagement,
        builder: (context, state) => const MembersManagementScreen(),
      ),
      GoRoute(
        path: memberDetails,
        builder: (context, state) {
          final member = state.extra as Member;
          return MemberDetailsScreen(member: member);
        },
      ),
      GoRoute(
        path: bookDetails,
        builder: (context, state) {
          final book = state.extra as Book;
          return BookDetailsScreen(book: book);
        },
      ),
      GoRoute(
        path: addBook,
        builder: (context, state) => const AddBookScreen(),
      ),
      GoRoute(
        path: addMember,
        builder: (context, state) => const AddMemberScreen(),
      ),
      GoRoute(
        path: qrScanner,
        builder: (context, state) => const QRScannerScreen(),
      ),
      GoRoute(
        path: payment,
        builder: (context, state) {
          final pendingMember = state.extra as Member;
          return PaymentScreen(pendingMember: pendingMember);
        },
      ),
      GoRoute(
        path: issueBook,
        builder: (context, state) => const IssueBookScreen(),
      ),
      GoRoute(
        path: returnBook,
        builder: (context, state) => const ReturnBookScreen(),
      ),
      GoRoute(
        path: memberDashboard,
        builder: (context, state) => const MemberDashboardScreen(),
      ),
      GoRoute(
        path: profile,
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
}
