import 'package:shared_preference/model/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {


  late SharedPreferences _sharedPreferences;
  //add username and password to share pref
  Future addUser(User user) async{

    _sharedPreferences = await SharedPreferences.getInstance();
    _sharedPreferences.setString('username', user.username);
    _sharedPreferences.setString('password', user.password);
    // _sharedPreferences.setString('token', 'ertyuiopoiu');

  }
  //get username and password from shared pref

  Future <User> getUser() async{
    _sharedPreferences = await SharedPreferences.getInstance();
    final username = _sharedPreferences.getString('username');
    final password = _sharedPreferences.getString('password');


    return User(
      username : username ?? '',
      password : password ?? '',
    );



  }
}
