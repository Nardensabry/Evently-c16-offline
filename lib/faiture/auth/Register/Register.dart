import 'package:evently/core/resource/assets_manager/assetsManager.dart';
import 'package:evently/core/resource/colorsManager/colorsManager.dart';
import 'package:evently/core/resource/validator/Validator.dart';
import 'package:evently/core/routesManager/routesManager.dart';
import 'package:evently/core/widget/customElevatedButtom/customElevatedButton.dart';
import 'package:evently/core/widget/custom_text_form_filed.dart';
import 'package:flutter/material.dart';
import 'package:evently/core/widget/customTextButtom/CustomTextButtom.dart';


class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  bool securePassword= true;
  bool secureRePassword=true;
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController rePasswordController;
 GlobalKey<FormState>formkey=GlobalKey<FormState>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    nameController=TextEditingController();
    emailController=TextEditingController();
    passwordController=TextEditingController();
    rePasswordController=TextEditingController();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text("Register",style: TextStyle(color: ColorsManager.Blue,fontSize: 22,fontWeight: FontWeight.bold),),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Form(
            key: formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(ImageAssets.eventlyLogo,width: 130,height: 141,),
                SizedBox(height: 24,),
                 CustomTextFormField(
                 controller: nameController,
                   validator: Validator.validateName,
                     label: "Name", prefixIcon: Icons.person),
                 SizedBox(height: 17,),
                 CustomTextFormField(
                   controller: emailController,
                   validator:Validator.validateEmail,

                   label: "E_mail", prefixIcon: Icons.email,keyboardType: TextInputType.emailAddress,),
                 SizedBox(height: 17,),
                 CustomTextFormField(
                   controller: passwordController,
                   validator: Validator.validatePassword,
                   isSecure: securePassword,
                   label: "Password", prefixIcon: Icons.lock,suffixIcon: IconButton(onPressed:onPasswordIconClicked
                       ,  icon: Icon(securePassword? Icons.visibility_off:Icons.visibility)),keyboardType: TextInputType.visiblePassword,),
                 SizedBox(height: 17,),
                 CustomTextFormField(
                   controller: rePasswordController,
                   validator:(value)=>Validator.validateRePassword(value, passwordController.text),
                   isSecure: securePassword,
                   label: "Re_Password", prefixIcon: Icons.lock,suffixIcon: IconButton(onPressed:onPasswordIconClicked
                       ,  icon: Icon(securePassword? Icons.visibility_off:Icons.visibility)),keyboardType: TextInputType.visiblePassword,),
                 SizedBox(height: 16,),
                CustomElevatedButton(title: "Create Account", onPress: createAccount),
                SizedBox(height: 16,),
                Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already Have Account ? ",style: Theme.of(context).textTheme.bodySmall,),
                    CustomTextButtom(text:"login",onTap:(){
                      Navigator.pushReplacementNamed(context, RoutesManager.login);
                    }),
                  ],
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
  bool isValidatePassword(String password) {
    return RegExp(
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$'
    ).hasMatch(password);
  }

  bool isValidEmail(String email){

   return RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(email);
  }
  void onPasswordIconClicked(){
    setState(() {
      securePassword=!securePassword;
    });
  }
  void onRePasswordIconClicked(){
    setState(() {
      secureRePassword=!securePassword;
    });
  }

  void createAccount() {
if (formkey.currentState?.validate()==false)return;
  }
  @override
  void dispose() {
  nameController.dispose();
  emailController.dispose();
  passwordController.dispose();
  rePasswordController.dispose();
    super.dispose();
  }
}

