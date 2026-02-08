// Part 3. Enums
enum AppState {
  loading,
  success,
  error,
  empty,
}

// Part 3. Enums: switch for different messages
String getMessage(AppState state) {
  switch (state) {
    case AppState.loading:
      return 'Loading data... Please wait.';
    case AppState.success:
      return 'Operation completed successfully.';
    case AppState.error:
      return 'Something went wrong.';
    case AppState.empty:
      return 'No data available.';
  }
}

void main() {
  // Part 3. Enums: print results for different values
  print('${AppState.loading.name}: ${getMessage(AppState.loading)}');
  print('${AppState.success.name}: ${getMessage(AppState.success)}');
  print('${AppState.error.name}: ${getMessage(AppState.error)}');
}
