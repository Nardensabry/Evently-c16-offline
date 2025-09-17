import 'package:evently/core/resource/assets_manager/assetsManager.dart';
import 'package:evently/core/resource/colorsManager/colorsManager.dart';
import 'package:evently/core/resource/validator/Validator.dart';
import 'package:evently/core/routesManager/routesManager.dart';
import 'package:evently/core/widget/customElevatedButtom/customElevatedButton.dart';
import 'package:evently/core/widget/customTextButtom/CustomTextButtom.dart';
import 'package:evently/core/widget/custom_text_form_filed.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  bool  securePassword= true;
  bool secureRePassword=true;
  GlobalKey<FormState>formKey=GlobalKey<FormState>();
  @override
  @override
  void initState() {
    super.initState();
    emailController=TextEditingController();
    passwordController=TextEditingController();
  }
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Form(
            key:formKey ,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(ImageAssets.eventlyLogo,width: 136,height: 186,),
                  SizedBox(height: 24,),
                CustomTextFormField(label: "E_mail", validator:Validator.validateEmail , controller:emailController,prefixIcon: Icons.email_rounded,keyboardType: TextInputType.emailAddress, ),
                SizedBox(height: 16,),
                CustomTextFormField(label: "password", validator: Validator.validatePassword, controller: passwordController,prefixIcon: Icons.lock,suffixIcon: IconButton(onPressed: onPasswordIconClicked, icon: Icon(securePassword? Icons.visibility_off:Icons.visibility)),keyboardType:   TextInputType.visiblePassword,),
                SizedBox(height: 19,),
                CustomTextButtom(text: "Forget Password",textAlign:TextAlign.right, onTap: (){})
               , SizedBox(height: 24,),
                CustomElevatedButton(
                    title: "login", onPress:login),
                SizedBox(height: 19,),
                Center(
                  child: Row(mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don’t Have Account ?  ",style: Theme.of(context).textTheme.bodySmall,),
                      CustomTextButtom(text:"Create Account",onTap:(){
                        Navigator.pushReplacementNamed(context, RoutesManager.register);

                      }),
                    ],
                  )
                ),
                SizedBox(height: 24,),
                Row(
                  children: [
                    Expanded(child: Divider(thickness: 1,color: ColorsManager.Blue,indent: 14,endIndent: 14,)),
                    Text("or",style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: ColorsManager.Blue
                    ),),
                    Expanded(child: Divider(thickness: 1,color: ColorsManager.Blue,indent: 14,endIndent: 14,)),
                  ],
                ),
                SizedBox(height: 24,),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16,),
                  side: BorderSide(color: ColorsManager.Blue,width: 2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))
                ),onPressed: (){},
                  child:Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(ImageAssets.googleIcon),SizedBox(width: 2,),

                  Text("login with google",style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: ColorsManager.Blue
                  ),)
                ],
              ) )
              ],
            ),
          ),
        ),
      ),
    );
  }
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  void onPasswordIconClicked(){
    setState(() {
      securePassword=!securePassword;
    });
  }

  void login() {
    if (formKey.currentState?.validate()==false)return;
  }
}

