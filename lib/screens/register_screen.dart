import 'package:afrood/components/custom_button.dart';
import 'package:afrood/components/custom_text_button.dart';
import 'package:afrood/screens/login_or_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pw_validator/flutter_pw_validator.dart';
import 'package:form_field_validator/form_field_validator.dart';

import '../../components/login_text_input_field.dart';

class RegisterScreen extends StatefulWidget {
  final void Function()? onPressed;
  const RegisterScreen({super.key, this.onPressed});
  @override
  State<RegisterScreen> createState() => _RegisterState();
}

class _RegisterState extends State<RegisterScreen> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final birthDateController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Future signUpUser() async {
    // Validate returns true if the form is valid, or false otherwise.
    if (_formKey.currentState!.validate()) {
      // If the form is valid, display a snackbar. In the real world,
      // you'd often call a server or save the information in a database.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            duration: Duration(seconds: 2),
            backgroundColor: Color.fromARGB(1000, 86, 167, 178),
            content: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  padding: const EdgeInsets.all(2.0),
                  child: CircularProgressIndicator(
                    color: Theme.of(context).colorScheme.tertiary,
                    strokeWidth: 3,
                  ),
                ),
                Text(
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                        fontWeight: FontWeight.bold,
                      ),
                  'Processing Data',
                ),
              ],
            )),
      );
/*       await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim()); */
    }
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    birthDateController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          leading: IconButton(
            color: Colors.white,
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) {
                  return const LoginOrHomeScreen();
                }),
              );
            },
          ),
          title: Text(
            'Create an account',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          centerTitle: true),
      backgroundColor: Theme.of(context).colorScheme.primary,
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
                      'Register below!',
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                            color: Theme.of(context).colorScheme.secondary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 5),
                    // Enter your email address to sign in
                    Text(
                      'Create an account using your details!',
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                    ),
                    const SizedBox(height: 5),
                    TextInputField(
                      keyboardType: TextInputType.name,
                      validator:
                          RequiredValidator(errorText: 'First name is required')
                              .call,
                      hinText: 'First name',
                      obscureText: false,
                      textEditingController: firstNameController,
                      prefixIcon: Icon(
                        Icons.mail_outline,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 5),
                    TextInputField(
                      keyboardType: TextInputType.name,
                      validator:
                          RequiredValidator(errorText: 'Last name is required')
                              .call,
                      hinText: 'Last name',
                      obscureText: false,
                      textEditingController: lastNameController,
                      prefixIcon: Icon(
                        Icons.mail_outline,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 5),
                    TextInputField(
                      keyboardType: TextInputType.datetime,
                      validator:
                          RequiredValidator(errorText: 'Birth date is required')
                              .call,
                      hinText: 'dd-MM-yyyy',
                      obscureText: false,
                      textEditingController: birthDateController,
                      prefixIcon: Icon(
                        Icons.mail_outline,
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
                              errorText: 'Please enter your password'),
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
                    const SizedBox(height: 5),
                    FlutterPwValidator(
                        width: 350,
                        height: 150,
                        minLength: 10,
                        onSuccess: () {},
                        controller: passwordController,
                        specialCharCount: 1,
                        lowercaseCharCount: 1,
                        uppercaseCharCount: 1,
                        numericCharCount: 1),
                    const SizedBox(height: 5),
                    TextInputField(
                      validator: (val) {
                        if (val!.isEmpty) {
                          return 'Confirm password is empty';
                        }
                        if (val != passwordController.text) {
                          return 'Not matching password';
                        }
                        return null;
                      },
                      hinText: 'Confirm your password',
                      obscureText: true,
                      textEditingController: confirmPasswordController,
                      prefixIcon: Icon(
                        Icons.lock_outline,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    //forgot password
                    const SizedBox(height: 5),
                    //sign in button
                    CustomButton(onTap: signUpUser, text: 'Sign Up'),
                    const SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already a member?',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                        ),
                        CustomTextButton(
                          onPressed: widget.onPressed,
                          text: 'Log In now',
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
}
