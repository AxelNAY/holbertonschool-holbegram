import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../methods/auth_methods.dart';
import 'home.dart';

class AddPicture extends StatefulWidget {
  final String email;
  final String password;
  final String username;

  const AddPicture({
    Key? key,
    required this.email,
    required this.password,
    required this.username,
  }) : super(key: key);

  @override
  State<AddPicture> createState() => _AddPictureState();
}

class _AddPictureState extends State<AddPicture> {
  Uint8List? _image;

  /// Select image from gallery
  void selectImageFromGallery() async {
    final ImagePicker picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: ImageSource.gallery);

    if (file != null) {
      final Uint8List imageBytes = await file.readAsBytes();
      setState(() {
        _image = imageBytes;
      });
    }
  }

  /// Select image from camera
  void selectImageFromCamera() async {
    final ImagePicker picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: ImageSource.camera);

    if (file != null) {
      final Uint8List imageBytes = await file.readAsBytes();
      setState(() {
        _image = imageBytes;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 28),

            const Text(
              "Holbegram",
              style: TextStyle(
                fontFamily: "Billabong",
                fontSize: 50,
              ),
            ),

            const SizedBox(height: 10),

            Image.asset(
              "lib/assets/images/logo.webp",
              width: 80,
              height: 60,
            ),

            const SizedBox(height: 24),

            Text(
              "Hello, ${widget.username} Welcome to\nHolbegram.",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Choose an image from your gallery or take a new one.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 24),

            /// Avatar / Image
            CircleAvatar(
              radius: 80,
              backgroundColor: Colors.transparent,
              backgroundImage: _image != null
                  ? MemoryImage(_image!)
                  : const AssetImage(
                      "lib/assets/images/Sample_User_Icon.png",
                    ) as ImageProvider,
            ),

            const SizedBox(height: 24),

            /// Icons row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.image,
                    color: Color.fromARGB(218, 226, 37, 24),
                    size: 32,
                  ),
                  onPressed: selectImageFromGallery,
                ),
                const SizedBox(width: 40),
                IconButton(
                  icon: const Icon(
                    Icons.camera_alt,
                    color: Color.fromARGB(218, 226, 37, 24),
                    size: 32,
                  ),
                  onPressed: selectImageFromCamera,
                ),
              ],
            ),

            const SizedBox(height: 32),

            /// Next button
            SizedBox(
              height: 48,
              width: 120,
              child: ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(
                    const Color.fromARGB(218, 226, 37, 24),
                  ),
                ),
                onPressed: () async {
                  print("Button pressed - Starting signup...");
                  print("Email: ${widget.email}");
                  print("Username: ${widget.username}");

                  try {
                    String result = await AuthMethode().signUpUser(
                      email: widget.email,
                      username: widget.username,
                      password: widget.password,
                      file: _image,
                    );

                    print("Signup result: $result");

                    if (!mounted) return;

                    if (result == "success") {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Home(),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(result)),
                      );
                    }
                  } catch (e, stack) {
                    print("EXCEPTION: $e");
                    print("STACK: $stack");
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Erreur: $e")),
                    );
                  }
                },
                child: const Text(
                  "Next",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
