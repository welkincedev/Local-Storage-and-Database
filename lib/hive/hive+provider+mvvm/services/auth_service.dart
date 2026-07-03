import 'package:hive_flutter/adapters.dart';
import 'package:loaclstorages_db/hive/hive+provider+mvvm/models/user.dart';

class HiveService {
  static const String boxName = 'users';

  Future<Box> getBox() async {
    return await Hive.openBox(boxName);
  }

  Future<bool> register(UserModel user) async {
    final box = await getBox();
    if (box.containsKey(user.username)) {
      return false;
    }
    await box.put(user.username, user.toMap());
    return true;
  }

  Future<bool> login(String username, String password) async {
    final box = await getBox();
    final data = await box.get(username);
    if (data == null) {
      return false;
    }
    return data['password'] == password;
  }
}

/*
*   {  how the key valur stored in hive
*     abc{username: abc, password: 1234}
*     }
*
* */