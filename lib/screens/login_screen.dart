import 'package:afrood/components/custom_button.dart';
import 'package:afrood/components/custom_text_button.dart';
import 'package:afrood/screens/forgot_pwd_screen.dart';
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';

import '../../components/login_text_input_field.dart';

class LoginScreen extends StatefulWidget {
  final void Function()? onPressed;
  final void Function()? onForgotPassword;
  const LoginScreen(
      {super.key, required this.onPressed, this.onForgotPassword});
  @override
  State<LoginScreen> createState() => _LoginState();
}

class _LoginState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String _errorMessage = '';

  void signUpUser() {
    // Validate returns true if the form is valid, or false otherwise.
    if (_formKey.currentState!.validate()) {
      // If the form is valid, display a snackbar. In the real world,
      // you'd often call a server or save the information in a database.
      ScaffoldMessenger.of(context).showSnackBar(
        //const SnackBar(content: Text('Processing Data')),
        SnackBar(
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
                const Text(
                  'Processing Data',
                ),
              ],
            )),
      );
    }
  }

/*   Future signInUser() async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim());
  } */

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 25.0,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 5),
                    //logo bild und text
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Container(
                          height: 100.0,
                          width: 100.0,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: Theme.of(context).colorScheme.primary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(2),
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(10),
                                image: DecorationImage(
                                    image: AssetImage(
                                        'lib/assets/pics/logo-color.png'),
                                    fit: BoxFit.fill), // inner circle color
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 50),
                    Text(
                      'Hello Again!',
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 5),
                    // Enter your email address to sign in
                    Text(
                      'Enter your email address and password to sign in!',
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: Theme.of(context).colorScheme.secondary,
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
                      hinText: 'Email',
                      obscureText: false,
                      textEditingController: emailController,
                      prefixIcon: Icon(
                        Icons.mail_outline,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 5),
                    //password inputfield
                    TextInputField(
                      validator: MultiValidator(
                        [
                          RequiredValidator(
                              errorText: 'Please enter a password'),
                          MinLengthValidator(10,
                              errorText:
                                  'Password should be atleast 10 characters'),
                          /* MaxLengthValidator(15,
                              errorText:
                                  "Password should not be greater than 15 characters"), */
                        ],
                      ).call,
                      hinText: 'Password',
                      obscureText: true,
                      textEditingController: passwordController,
                      prefixIcon: Icon(
                        Icons.lock_outline,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    //forgot password
                    const SizedBox(height: 3),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CustomTextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) {
                                return const ForgotPasswordScreen();
                              }),
                            );
                          },
                          text: 'Forgot Password?',
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    //sign in button
                    CustomButton(
                        onTap: () {},
                        //signInUser,
                        text: 'Sign In'),
                    const SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'New here?',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                        ),
                        CustomTextButton(
                          onPressed: widget.onPressed,
                          text: 'Register now',
                        ),
                      ],
                    ),
                    //not a member?register now
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Function to validate the password
  String validatePassword(String password) {
    // Reset error message
    _errorMessage = '';

    // Password length greater than 6
    if (password.length < 8) {
      _errorMessage += 'Password must be longer than 8 characters.\n';
    }

    // Contains at least one uppercase letter
    if (!password.contains(RegExp(r'[A-Z]'))) {
      _errorMessage += '• Uppercase letter is missing.\n';
    }

    // Contains at least one lowercase letter
    if (!password.contains(RegExp(r'[a-z]'))) {
      _errorMessage += '• Lowercase letter is missing.\n';
    }

    // Contains at least one digit
    if (!password.contains(RegExp(r'[0-9]'))) {
      _errorMessage += '• Digit is missing.\n';
    }

    // Contains at least one special character
    if (!password.contains(RegExp(r'[!@#%^&*(),.?":{}|<>]'))) {
      _errorMessage += '• Special character is missing.\n';
    }

    // If there are no error messages, the password is valid
    return _errorMessage;
  }
}
