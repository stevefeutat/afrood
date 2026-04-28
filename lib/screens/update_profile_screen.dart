import 'dart:io';
import 'package:afrood/components/custom_button.dart';
import 'package:afrood/components/login_text_input_field.dart';
import 'package:afrood/models/user.dart';
import 'package:afrood/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:logger/logger.dart';

class UpdateProfileScreen extends StatefulWidget {
  final User user;
  const UpdateProfileScreen({super.key, required this.user});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileState();
}

class _UpdateProfileState extends State<UpdateProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController(text:users[0].email);
  final nameController = TextEditingController(text:users[0].name);
  final phoneController = TextEditingController(text:users[0].phone);

  File? image;
  var logger = Logger(
    printer: PrettyPrinter(),
  );
  
  void updateProfile() {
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

  Future pickImageFromGallery() async {
    try {
      final image = await ImagePicker().pickImage(source: ImageSource.gallery);

      if (image == null) return;

      final imageTemp = File(image.path);

      setState(() {
        this.image = imageTemp;
      });
    } on PlatformException catch (e) {
      logger.d('Failed to pick image: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: IconButton(
            color: Colors.black,
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) {
                  return ProfileScreen(
                    user: users[0],
                  );
                }),
              );
            },
          ),
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: Text(
            'Edit Profile',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          centerTitle: true),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 25.0,
          ),
          child: Center(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Stack(children: [
                    const SizedBox(height: 5.0),
                    SizedBox(
                      height: 120,
                      width: 120,
                      child: image != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(100),
                              child: Image.file(
                                image!,
                                fit: BoxFit.cover,
                              ),
                            )
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(100),
                              child: const Icon(
                                Icons.person,
                                size: 120.0,
                                color: Color(0xFF404040),
                              ),
                            ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 35,
                        height: 35,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Theme.of(context).colorScheme.secondary),
                        child: Center(
                          child: IconButton(
                            icon: Icon(
                              Icons.camera_alt_rounded,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            onPressed: pickImageFromGallery,
                          ),
                        ),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 5.0),
                  TextInputField(
                    keyboardType: TextInputType.name,
                    validator: MultiValidator(
                      [
                        RequiredValidator(errorText: 'name is required'),
                      ],
                    ).call,
                    hinText: 'Full name',
                    obscureText: false,
                    textEditingController: nameController,
                    prefixIcon: Icon(
                      Icons.person_outlined,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 5),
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
                  TextInputField(
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      String patttern = r'(^(?:[+0]9)?[0-9]{10,12}$)';
                      RegExp regExp = RegExp(patttern);
                      if (value!.isEmpty) {
                        return 'Please enter mobile number';
                      } else if (!regExp.hasMatch(value)) {
                        return 'Please enter valid mobile number';
                      }
                      return null;
                    },
                    /* MultiValidator(
                      [
                        RequiredValidator(
                            errorText: 'Phone number is required'),
                      ],
                    ).call */
                    hinText: 'Phone Number',
                    obscureText: false,
                    textEditingController: phoneController,
                    prefixIcon: Icon(
                      Icons.phone_outlined,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  CustomButton(onTap: updateProfile, text: 'Update Profile'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
