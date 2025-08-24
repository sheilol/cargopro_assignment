import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../routes/app_routes.dart';

enum AuthStep { idle, sending, codeSent, verifying, authed }

class AuthController extends GetxController {
  final _auth = FirebaseAuth.instance;

  final Rx<AuthStep> step = AuthStep.idle.obs;
  final RxnString verificationId = RxnString();
  final Rxn<User> user = Rxn<User>();

  @override
  void onInit() {
    super.onInit();
    _auth.authStateChanges().listen((u) {
      user.value = u;
      if (u == null) {
        Get.offAllNamed(Routes.auth);
      } else {
        Get.offAllNamed(Routes.home);
      }
    });
  }

  Future<void> sendCode(String phone) async {
    step.value = AuthStep.sending;
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phone,
        verificationCompleted: (cred) async {
          await _auth.signInWithCredential(cred);
          step.value = AuthStep.authed;
        },
        verificationFailed: (e) {
          step.value = AuthStep.idle;
          Get.snackbar('Verification failed', e.message ?? 'Unknown error');
        },
        codeSent: (verId, _) {
          verificationId.value = verId;
          step.value = AuthStep.codeSent;
          Get.snackbar('OTP Sent', 'Please check your messages');
        },
        codeAutoRetrievalTimeout: (verId) {
          verificationId.value = verId;
          if (step.value != AuthStep.authed) step.value = AuthStep.codeSent;
        },
      );
    } catch (e) {
      step.value = AuthStep.idle;
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> verifyCode(String code) async {
    final verId = verificationId.value;
    if (verId == null) {
      Get.snackbar('Error', 'No verification session.');
      return;
    }
    step.value = AuthStep.verifying;
    try {
      final cred = PhoneAuthProvider.credential(
        verificationId: verId,
        smsCode: code,
      );
      await _auth.signInWithCredential(cred);
      step.value = AuthStep.authed;
    } on FirebaseAuthException catch (e) {
      step.value = AuthStep.codeSent;
      Get.snackbar('Invalid code', e.message ?? 'Please retry');
    } catch (e) {
      step.value = AuthStep.codeSent;
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
    step.value = AuthStep.idle;
  }
}
