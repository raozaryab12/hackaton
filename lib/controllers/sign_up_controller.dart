// ignore_for_file: unused_field, unnecessary_nullable_for_final_variable_declarations, body_might_complete_normally_nullable, unused_local_variable, duplicate_import

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ewallet/models/usermodels.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:ewallet/models/usermodels.dart';

class SignUpController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _fireStore = FirebaseFirestore.instance;

  //for password visibiblity
  var isPasswordVisible = true.obs;
  var isConfirmPasswordVisible = true.obs;

  Future<UserCredential?> signUpMethod(
    String userEmail,
    String userPassword,
    String userDeviceToken,
  ) async {
    try {
      EasyLoading.show(status: "Please wait");
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(
            email: userEmail,
            password: userPassword,
          );
      //send email verification
      await userCredential.user!.sendEmailVerification();
      UserModel userModel = UserModel(
        uId: userCredential.user!.uid,
        email: userEmail,
        userDeviceToken: userDeviceToken,
        isAdmin: false,
        isActive: true,
        createdOn: DateTime.now(),
      );

      //add data into database
      _fireStore
          .collection("users")
          .doc(userCredential.user!.uid)
          .set(userModel.toMap());
      EasyLoading.dismiss();

      return userCredential;
    } on FirebaseException catch (e) {
      EasyLoading.dismiss();
      Get.snackbar(
        "Error",
        "$e",
        snackPosition: SnackPosition.BOTTOM,
        // backgroundColor: AppConstant.secColor,
        // colorText: AppConstant.textColor,
      );
    }
  }
}
