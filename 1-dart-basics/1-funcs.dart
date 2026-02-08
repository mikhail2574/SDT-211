// Part 1. Functions
int sum(int a, int b) => a + b;

// Part 1. Functions: named parameters
bool isUserActive({required int loginCount, bool isBlocked = false}) =>
    !isBlocked && loginCount > 0;

// Part 1. Functions: unnamed (optional positional) parameter
String buildGreeting(String name, [String city = 'Unknown city']) =>
    'Hello, $name from $city!';

void main() {
  // Part 1. Functions: calling arrow functions and printing results
  print('sum(7, 5) = ${sum(7, 5)}');
  print(
    'isUserActive(loginCount: 3, isBlocked: false) = '
    '${isUserActive(loginCount: 3, isBlocked: false)}',
  );
  print('buildGreeting("Olha") = ${buildGreeting("Olha")}');
  print('buildGreeting("Olha", "Lviv") = ${buildGreeting("Olha", "Lviv")}');

  // Part 1. Functions: anonymous functions
  final numbers = [1, 2, 3, 4, 5];
  final squaredNumbers = numbers.map((number) {
    return number * number;
  }).toList();
  print('Anonymous map result = $squaredNumbers');

  numbers.forEach((number) {
    if (number.isEven) {
      print('Anonymous forEach found even number: $number');
    }
  });
}
