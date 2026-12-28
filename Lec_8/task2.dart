class LibraryItem {
  final String id;
  final String title;
  bool isAvailable = true;

  LibraryItem({required this.id, required this.title});

  int get borrowDays => 7;
  double get fineRate => 5.0;
}

class Book extends LibraryItem {
  final String author;

  Book({required super.id, required super.title, required this.author});

  @override
  int get borrowDays => 7;

  @override
  double get fineRate => 5.0;
}

class Magazine extends LibraryItem {
  final int issueNumber;

  Magazine({
    required super.id,
    required super.title,
    required this.issueNumber,
  });

  @override
  int get borrowDays => 3;

  @override
  double get fineRate => 2.0;
}

class Member {
  final String id;
  final String name;

  Member({required this.id, required this.name});
}

class Borrow {
  final LibraryItem item;
  final Member member;
  final DateTime dueDate;
  DateTime? returnDate;

  Borrow({required this.item, required this.member, required this.dueDate});

  double fine() {
    final end = returnDate ?? DateTime.now();
    final lateDays = end.difference(dueDate).inDays;
    return lateDays > 0 ? lateDays * item.fineRate : 0;
  }
}

class Library {
  final List<LibraryItem> items = [];
  final List<Member> members = [];
  final List<Borrow> borrows = [];

  void addItem(LibraryItem item) => items.add(item);
  void addMember(Member member) => members.add(member);

  List<LibraryItem> search(String query) {
    final q = query.toLowerCase();
    return items.where((item) {
      final matchesTitle = item.title.toLowerCase().contains(q);
      final matchesAuthor =
          item is Book && item.author.toLowerCase().contains(q);
      return matchesTitle || matchesAuthor;
    }).toList();
  }

  bool borrowItem(String itemId, String memberId, {DateTime? borrowDate}) {
    final item = items.where((i) => i.id == itemId).firstOrNull;
    final member = members.where((m) => m.id == memberId).firstOrNull;

    if (item == null || member == null || !item.isAvailable) {
      print('Cannot borrow item.');
      return false;
    }

    item.isAvailable = false;
    final start = borrowDate ?? DateTime.now();
    borrows.add(
      Borrow(
        item: item,
        member: member,
        dueDate: start.add(Duration(days: item.borrowDays)),
      ),
    );
    return true;
  }

  double returnItem(String itemId, {DateTime? returnDate}) {
    for (final loan in borrows) {
      if (loan.item.id == itemId && loan.returnDate == null) {
        loan.returnDate = returnDate ?? DateTime.now();
        loan.item.isAvailable = true;
        return loan.fine();
      }
    }
    return 0;
  }

  List<Borrow> overdueBorrows() {
    return borrows.where((b) => b.returnDate == null && b.fine() > 0).toList();
  }
}

void main() {
  Library library = Library();

  library.addItem(Book(id: 'B1', title: 'Dart Basics', author: 'Ali'));
  library.addItem(Magazine(id: 'M10', title: 'Tech Weekly', issueNumber: 42));
  library.addMember(Member(id: 'M1', name: 'Sara'));

  DateTime tenDaysAgo = DateTime.now().subtract(const Duration(days: 10));
  library.borrowItem('B1', 'M1', borrowDate: tenDaysAgo);
  library.borrowItem('M10', 'M1', borrowDate: tenDaysAgo);

  print(
    'Search "dart": ${library.search('dart').map((i) => i.title).toList()}',
  );
  print('Overdue count: ${library.overdueBorrows().length}');

  print('Return B1 fine: ${library.returnItem('B1')}');
  print('Return M10 fine: ${library.returnItem('M10')}');
}
