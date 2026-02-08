// Part 5.3 Null Safety Basics: model class with nullable fields
class UserProfile {
  final String? nickname;
  final int? age;

  UserProfile({
    this.nickname,
    this.age,
  });
}

void main() {
  // Part 5.1 Null Safety Basics: non-nullable variables
  String appName = 'Profile Manager';
  int maxProfiles = 100;
  print('Non-nullable -> appName: $appName, maxProfiles: $maxProfiles');

  // Part 5.1 Null Safety Basics: nullable variables
  String? optionalCity;
  int? optionalScore = 42;
  print('Nullable -> optionalCity: $optionalCity, optionalScore: $optionalScore');

  // Part 5.2 Null Safety operators: ?. (safe access)
  print('City length with ?. -> ${optionalCity?.length}');

  // Part 5.2 Null Safety operators: ?? (default value)
  String cityLabel = optionalCity ?? 'City is not set';
  print('City label with ?? -> $cityLabel');

  // Part 5.2 Null Safety operators: ??= (assign if null)
  optionalCity ??= 'Kyiv';
  print('City after ??= -> $optionalCity');

  // Part 5.4 Null Safety Basics: object with values present
  final fullProfile = UserProfile(
    nickname: 'Misha',
    age: 28,
  );
  print(
    'Full profile -> nickname: ${fullProfile.nickname ?? "N/A"}, '
    'age: ${fullProfile.age ?? -1}',
  );

  // Part 5.4 Null Safety Basics: object with null values
  final emptyProfile = UserProfile();
  print(
    'Empty profile -> nickname: ${emptyProfile.nickname ?? "N/A"}, '
    'age: ${emptyProfile.age ?? -1}',
  );

  // Part 5.2 Null Safety operators: ! (null assertion after null check)
  String? verifiedNickname = fullProfile.nickname;
  if (verifiedNickname != null) {
    print('Nickname with ! -> ${verifiedNickname!.toUpperCase()}');
  }
}
