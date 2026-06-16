import '../models/user_model.dart';

class UserController {
  static final List<UserModel> users = [];

  static String? addUser(UserModel user) {
    for (final u in users) {
      if (u.email == user.email) {
        return 'This email is already registered';
      }
    }
    users.add(user);
    return null;
  }

  static UserModel? getUser(String email, String password) {
    for (final u in users) {
      if (u.email == email && u.password == password) {
        return u;
      }
    }
    return null;
  }
}
