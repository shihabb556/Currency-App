

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_app/screens/page/home_screen.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:get/get.dart';

class AuthController extends GetxController{
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confrimPassController;
  late GlobalKey<FormState> key;

  RxBool isLogIn =true.obs;
  RxBool isPasswordVisible=false.obs;
  RxBool isConfirmPasswordVisible =false.obs;

  @override
  void onInit(){
    super.onInit();

    emailController =TextEditingController();
    passwordController= TextEditingController();
    confrimPassController=TextEditingController();
    key= GlobalKey<FormState>();
  }
  Future<void> signIn()async{
    try{
      final creditial =await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      print("Sing In Successfull : ${creditial.user?.uid}");
      Get.snackbar("Sucess", "Sign In Successfull");

      Get.offAll(HomeScreen());
    } on FirebaseAuthException catch(e){
      Get.snackbar("error",e.message.toString());
    }catch(e){
      Get.snackbar("Error", "something is wrong");
    }

  }
  Future<void> signUp()async{
    try{
      final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim());

      print("SingUp SuccessFull: ${credential.user?.uid}");

      Get.snackbar("Suceess", "singUp SuccessFull");
      isLogIn.toggle();
     }on FirebaseAuthException catch(e){
      Get.snackbar("Error", e.message.toString());
    }catch(e){
      Get.snackbar("Error", 'something went wrong');
    }
  }
  void onSubmit(){
    if(key.currentState!.validate()){
      if(isLogIn.value){
        signIn();
      }else{
        signUp();
      }
    }
  }
  void showConfirmPass(){
    isConfirmPasswordVisible.toggle();
  }
  void resetState(){
    key.currentState?.reset();
    isLogIn.toggle();
  }

  @override
  void onClose(){
    emailController.dispose();
    passwordController.dispose();
    confrimPassController.dispose();
    super.onClose();
  }

}





