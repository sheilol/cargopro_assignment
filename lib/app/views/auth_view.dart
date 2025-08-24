import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../routes/app_routes.dart';

class AuthView extends StatefulWidget {
  const AuthView({super.key});

  @override
  State<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<AuthView> {
  final _c = Get.find<AuthController>();
  final _phone = TextEditingController();
  final _otp = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Obx(() {
              return Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _phone,
                      decoration: const InputDecoration(labelText: 'Phone (+91xxxxxxxxxx)'),
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 12),
                    if (_c.step.value == AuthStep.codeSent || _c.step.value == AuthStep.verifying) ...[
                      TextFormField(
                        controller: _otp,
                        decoration: const InputDecoration(labelText: 'OTP'),
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 12),
                    ],
                    FilledButton(
                      onPressed: _c.step.value == AuthStep.sending || _c.step.value == AuthStep.verifying
                          ? null
                          : () async {
                              if (_c.step.value == AuthStep.codeSent) {
                                await _c.verifyCode(_otp.text.trim());
                              } else {
                                await _c.sendCode(_phone.text.trim());
                              }
                            },
                      child: Text(_c.step.value == AuthStep.codeSent ? 'Verify OTP' : 'Send OTP'),
                    ),
                    if (_c.user.value != null) ...[
                      const SizedBox(height: 16),
                      FilledButton.tonal(
                        onPressed: () => Get.offAllNamed(Routes.home),
                        child: const Text('Continue to app'),
                      )
                    ]
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
