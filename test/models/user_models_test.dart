import 'package:flutter_test/flutter_test.dart';
import 'package:reddit_application/models/user_models.dart';

void main() {
  Map<String, dynamic> userJson(Object awards) => {
    'name': 'User',
    'profilePic': 'profile.png',
    'banner': 'banner.png',
    'uid': 'user-id',
    'isAuthenticated': 'true',
    'karma': 0,
    'awards': awards,
  };

  test('reads awards stored as a list', () {
    final user = UserModel.fromJson(userJson(['gold', 'platinum']));

    expect(user.awards, ['gold', 'platinum']);
  });

  test('reads legacy awards stored as a comma-separated string', () {
    final user = UserModel.fromJson(userJson('gold, platinum'));

    expect(user.awards, ['gold', 'platinum']);
  });

  test('reads legacy awards stored as a JSON list string', () {
    final user = UserModel.fromJson(userJson('["gold", "platinum"]'));

    expect(user.awards, ['gold', 'platinum']);
  });

  test('treats an empty legacy awards string as no awards', () {
    final user = UserModel.fromJson(userJson(''));

    expect(user.awards, isEmpty);
  });
}
