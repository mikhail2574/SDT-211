// Part 2.1 Classes: base class
class Employee {
  final String name;
  final String department;

  Employee({
    required this.name,
    required this.department,
  });

  String getSummary() => 'Employee: $name, Department: $department';
}

// Part 2.2 Classes & Inheritance: child class with extends
class Manager extends Employee {
  final int teamSize;

  Manager({
    required super.name,
    required super.department,
    required this.teamSize,
  });

  @override
  String getSummary() =>
      'Manager: $name, Department: $department, Team size: $teamSize';
}

void main() {
  // Part 2.3 Classes: objects and output
  final employee = Employee(
    name: 'Iryna',
    department: 'Quality Assurance',
  );
  final manager = Manager(
    name: 'Taras',
    department: 'Engineering',
    teamSize: 6,
  );

  print(employee.getSummary());
  print(manager.getSummary());
}
