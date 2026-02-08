// Part 4. Mixins
mixin Loggable {
  String logMessage(String message) => '[LOG] $message';
}

// Part 4. Mixins: first class with mixin
class ApiService with Loggable {
  final String endpoint;

  ApiService(this.endpoint);

  String fetchData() => logMessage('Data loaded from $endpoint');
}

// Part 4. Mixins: second class with mixin
class FileService with Loggable {
  final String fileName;

  FileService(this.fileName);

  String saveData() => logMessage('Data saved to $fileName');
}

void main() {
  // Part 4. Mixins: call mixin methods from both classes
  final apiService = ApiService('/users');
  final fileService = FileService('report.txt');

  print(apiService.fetchData());
  print(fileService.saveData());
}
