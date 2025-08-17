import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:e_commerce/core/string/links.dart';

class CustomUserAccountDrawerHeader extends StatefulWidget {
  const CustomUserAccountDrawerHeader({super.key});

  @override
  State<CustomUserAccountDrawerHeader> createState() =>
      _CustomUserAccountDrawerHeaderState();
}

class _CustomUserAccountDrawerHeaderState
    extends State<CustomUserAccountDrawerHeader> {
  String? userName;
  String? email;
  String? _selectedImagePath;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('userName') ?? 'User Name';
      email = prefs.getString('email') ?? 'email@example.com';
      _selectedImagePath = prefs.getString('profileImagePath');
    });
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _selectedImagePath = image.path;
      });

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('profileImagePath', image.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return UserAccountsDrawerHeader(
      accountName: Text(
        userName ?? 'User Name',
        style: const TextStyle(color: Colors.white),
      ),
      accountEmail: Text(
        email ?? 'email@example.com',
        style: const TextStyle(color: Colors.white),
      ),
      currentAccountPicture: Stack(
     clipBehavior: Clip.none,
        children: [
          CircleAvatar(
            radius: 55,
            backgroundImage: _selectedImagePath != null
                ? FileImage(File(_selectedImagePath!)) as ImageProvider
                : AssetImage(AssetsLinks.noProfilePic),
          ),
          Positioned(
            right: -6,
            bottom: -4,
            child: GestureDetector(
              onTap: ()async{
                await _pickImage();
              },
              child: Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey
                ),
                child: Center(
                  child: CircleAvatar(
                    radius: 30,
                    backgroundColor: const Color.fromARGB(255, 195, 193, 193),
                    child: Icon(
                      Icons.camera_alt_rounded,
                      color: Colors.black,
                      size:23,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AssetsLinks.backGroundImage),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
