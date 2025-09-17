class Validator{
  static String ? validateName(String ?value){
    if(value==null||value.trim().isEmpty){
      return "please,enter your name";
    }
    return null;


  }
  static String ? validateEmail(String? value){
    var RegEx=  RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");

    if(value==null||value.trim().isEmpty){
      return "please,enter your email";
    }
    if (!RegEx.hasMatch(value)){
      return "invalid email";
    }
    return null;


  }
  static String ? validatePassword(String ?value){
    var RegEx=  RegExp(
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$'
    );
    if(value==null||value.trim().isEmpty){
      return "please,enter your password";
    }
    if(!RegEx.hasMatch(value)){
      return "invalid password";
    }
    return null;


  }
  static String? validateRePassword(String? rePassword, String password) {
    if (rePassword == null || rePassword.trim().isEmpty) {
      return "please, re-enter your password";
    }
    if (rePassword != password) {
      return "passwords do not match";
    }
    return null;
  }

}