void main() {
  List<double> marks = [85, 42, 91.5, 67, 50, 78, 34.5];

  double average = calculateAverage(marks);
  double highest = getHighestMark(marks);
  double lowest = getLowestMark(marks);
  int passed = countPassedStudents(marks);
  int passedHighBar = countPassedStudents(marks, passMark: 75);
  print("Average $average");
  print("Hights $highest");
  print("Lowers $lowest");
  print("Passed $passed");
  print("Failed $passedHighBar");

  List<double> emptyMarks = [];
  print('\n--- Empty List Check ---');
  print('Average: ${calculateAverage(emptyMarks)}');
  print('Highest: ${getHighestMark(emptyMarks)}');
  print('Lowest: ${getLowestMark(emptyMarks)}');
  print('Passed: ${countPassedStudents(emptyMarks)}');
}

double calculateAverage(List<double> marks) {
  if (marks.isEmpty) {
    return 0;
  }

  double sum = 0;
  for (int i = 0; i < marks.length; i++) {
    sum += marks[i];
  }
  return sum / marks.length;
}

double getHighestMark(List<double> marks) {
  if (marks.isEmpty) {
    return 0;
  }
  double highest = marks.first;
  for (double mark in marks) {
    if (mark > highest) {
      highest = mark;
    }
  }
  return highest;
}

double getLowestMark(List<double> marks) {
  if (marks.isEmpty) {
    return 0;
  }
  double low = marks.first;
  for (double mark in marks) {
    if (mark < low) {
      low = mark;
    }
  }
  return low;
}

int countPassedStudents(List<double> marks, {double passMark = 50}) {
  if (marks.isEmpty) return 0;

  int count = 0;
  for (double mark in marks) {
    if (mark >= passMark) {
      count++;
    }
  }
  return count;
}
