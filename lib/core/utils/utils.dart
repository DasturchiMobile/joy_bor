import 'package:email_checker_pro/email_checker_pro.dart';
import 'package:joy_bor/core/services/local_storage.dart';

class Utils {
  static validator(String? text, {String? message, required int minLen}) {
    if (text == null || text.isEmpty) {
      return "It's required field";
    }
    if(text.length < minLen){
      return message ?? "";
    }
    return null;
  }

  static emailValidator(String? value){
    if(value == null || value.isEmpty){
      return "Enter your email";
    }
    if(!EmailCheckerPro.isValidEmail(value)){
      return "Enter valid email";
    }
    return null;
  }

  static String getLanguage(){
    final lang = StorageRepository.getString(keyOfValue: "lang") ?? "uz";
    return lang;
  }
}