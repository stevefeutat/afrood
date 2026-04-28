import 'package:afrood/screens/login_or_register.dart';
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:logger/logger.dart';

import '../../components/custom_button.dart';
import '../../components/login_text_input_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final void Function()? onPressed;
  const ForgotPasswordScreen({super.key, this.onPressed});
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPasswordScreen> {
  final emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  var logger = Logger();
  void processingPasswordReset() {
    // Validate returns true if the form is valid, or false otherwise.
    if (_formKey.currentState!.validate()) {
      // If the form is valid, display a snackbar. In the real world,
      // you'd often call a server or save the information in a database.
      ScaffoldMessenger.of(context).showSnackBar(
        //const SnackBar(content: Text('Processing Data')),
        SnackBar(
            duration: const Duration(seconds: 5),
            backgroundColor: Colors.black,
            content: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  padding: const EdgeInsets.all(2.0),
                  child: const CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 3,
                  ),
                ),
                Text(
                  'We have processed your request, and a new password has been sent to the email address associated with your account. Please check your inbox for further instructions on how to access your account.',
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
              ],
            )),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

/*   Future resetPassword() async {
    // Validate returns true if the form is valid, or false otherwise.
    //if (_formKey.currentState!.validate()) {
    try {
      await FirebaseAuth.instance
          .sendPasswordResetEmail(email: emailController.text.trim());
    } on FirebaseException catch (e) {
      logger.d(e);
      showErrorDialog(e.message!.toString());
    }
    // }
      showSuccessDialog(
          'We have processed your request, and a link has been sent to the email address associated with your account. \nPlease check your inbox for further instructions.');
  } */

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          leading: IconButton(
            color: Colors.white,
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) {
                  return const LoginOrRegisterScreen();
                }),
              );
            },
          ),
          title: Text(
            'Forgot Password',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          centerTitle: true),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 25.0,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  //logo bild und text
                  const SizedBox(height: 5),
                  Container(
                    height: 120.0,
                    width: 120.0,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.lock_outline,
                      color: Theme.of(context).colorScheme.secondary,
                      size: 100,
                    ),
                  ),

                  const SizedBox(height: 5),
                  //welcome message text
                  Text(
                    'To help you regain access, please provide us with the email address associated with your account.',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                  const SizedBox(height: 5),
                  //usermail inputfield
                  TextInputField(
                    keyboardType: TextInputType.emailAddress,
                    validator: MultiValidator(
                      [
                        RequiredValidator(errorText: 'Email is required'),
                        EmailValidator(
                            errorText: 'Please enter a valid email address'),
                      ],
                    ).call,
                    hinText: 'Enter Your Email Address Here',
                    obscureText: false,
                    textEditingController: emailController,
                    prefixIcon: Icon(
                      Icons.mail_outline,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 5),
                  //sign in button
                  CustomButton(
                      onTap: (){},
                      //resetPassword,
                      text: 'Reset Password'),
                  const SizedBox(height: 100),

                  //not a member?register now
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  showSuccessDialog(String successMessage) {
    // set up the AlertDialog
    AlertDialog successAlert = AlertDialog(
      title: Text(
        'Reset successfull',
        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Theme.of(context).colorScheme.secondary,
              fontWeight: FontWeight.bold,
            ),
      ),
      icon: const Icon(Icons.done_all_rounded),
      iconColor: Colors.green,
      content: Text(
        successMessage,
        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(); // dismiss dialog
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) {
                return const LoginOrRegisterScreen();
              }),
            );
          },
          child: Center(
            child: Text(
              'OK',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ),
      ],
    );

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return successAlert;
      },
    );
  }

  showErrorDialog(String errortext) {
    // set up the AlertDialog
    AlertDialog errorAlert = AlertDialog(
      title: Text(
        'Password reset failed',
        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Theme.of(context).colorScheme.secondary,
              fontWeight: FontWeight.bold,
            ),
      ),
      icon: const Icon(Icons.error_rounded),
      iconColor: Theme.of(context).colorScheme.error,
      content: Text(
        errortext,
        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(); // dismiss dialog
          },
          child: Center(
            child: Text(
              'OK',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ),
      ],
    );

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return errorAlert;
      },
    );
  }
}
