import 'package:get/get.dart';

class Message extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      'hello': 'Hello',
      'world': 'World',
      'logged in': 'Logged im as @name \n email is @email',
    },
    'fa_IR': {
      'hello': 'سلام',
      'world': 'دنیا',
      'logged in': 'وارد شدید به سامانه به نام @name \n ایمیل شما @email است',
    },
  };
}
