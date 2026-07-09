import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tasky/features/welcome/login_screen.dart';
import 'package:tasky/features/profile/user_details_screen.dart';
import 'package:tasky/core/helper/custom_svg_picture.dart';
import '../../core/theme/theme_controller.dart';
import '../../services/preferences_manager.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = "Gust";
  String motivation_quote = "One task at a time. One step closer.";
  String? userImagePath;

  @override
  void initState() {
    super.initState();
    _getUserDetails();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Profile", style: Theme.of(context).textTheme.displaySmall),
          SizedBox(height: 8),
          Center(
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CircleAvatar(
                      backgroundImage:
                          userImagePath == null
                              ? AssetImage("lib/assets/images/person.png")
                              : FileImage(File(userImagePath!)),
                      radius: 48,
                      backgroundColor: Colors.transparent,
                    ),
                    GestureDetector(
                      child: Container(
                        height: 34,
                        width: 34,
                        child: Icon(Icons.camera_alt_outlined),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                      onTap: (){
                        showSelectImageDialog(context,  (XFile file){
                        _saveImage(file);
                          setState(() {
                            userImagePath = file.path;
                          });
                        });
                        },
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(userName, style: Theme.of(context).textTheme.displaySmall),
                SizedBox(height: 4),
                Text(
                  motivation_quote,
                  style: Theme.of(
                    context,
                  ).textTheme.displaySmall!.copyWith(fontSize: 14),
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          Text(
            "Profile Info",
            style: Theme.of(context).textTheme.displayMedium,
          ),
          ListTile(
            onTap: () async {
              bool isTrue = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return UserDetailsScreen();
                  },
                ),
              );
              if (isTrue) {
                _getUserDetails();
                setState(() {});
              }
            },
            contentPadding: EdgeInsets.zero,
            leading: CustomSvgPicture(path: "lib/assets/images/person.svg"),
            title: Text("Person Details"),
            trailing: CustomSvgPicture(path: "lib/assets/images/arrwo.svg"),
          ),
          Divider(thickness: 1, endIndent: 10, indent: 10),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CustomSvgPicture(path: "lib/assets/images/moon.svg"),
            title: Text("Dark Mode"),
            trailing: ValueListenableBuilder(
              valueListenable: ThemeController.themeNotifier,
              builder: (context, ThemeMode value, Widget? child) {
                return Switch(
                  value: value == ThemeMode.dark,
                  onChanged: (value) {
                    setState(() {
                      ThemeController.toggleTheme();
                    });
                  },
                );
              },
            ),
          ),
          Divider(thickness: 1, endIndent: 10, indent: 10),
          ListTile(
            onTap: () async {
              PreferencesManager().remove("userName");
              PreferencesManager().remove("motivation_quote");
              PreferencesManager().remove("tasks");
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return LoginScreen();
                  },
                ),
                (Route<dynamic> route) => false,
              );
            },
            contentPadding: EdgeInsets.zero,
            leading: CustomSvgPicture(path: "lib/assets/images/logout.svg"),
            title: Text("Log Out"),
            trailing: CustomSvgPicture(path: "lib/assets/images/arrwo.svg"),
          ),
        ],
      ),
    );
  }

  void showSelectImageDialog(context, Function(XFile) selectedFile) {
    showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          title: Text(
            "Select Image",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          children: [
            SimpleDialogOption(
              onPressed: ()async {
                Navigator.pop(context);
                XFile? image = await ImagePicker().pickImage(source: ImageSource.camera);
                 if(image != null){
                  selectedFile(image);
                }
              },
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.camera_alt_outlined),
                  SizedBox(width: 8),
                  Text(
                    "Camera",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
            SimpleDialogOption(
              onPressed: ()async {
                  Navigator.pop(context);
                  XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
                  if(image != null){
                    selectedFile(image);
                }
              },
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.photo_library_outlined),
                  SizedBox(width: 8),
                  Text(
                    "LibraryS",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  _getUserDetails(){

    setState(() {
      userName = PreferencesManager().getString("userName") ?? "";
      motivation_quote =
          PreferencesManager().getString("motivation_quote") ??
              "One task at a time. One step closer.";
      userImagePath = PreferencesManager().getString("imagePath");
      print("imagePath : "+PreferencesManager().getString("imagePath").toString());

    });
  }

  void _saveImage(XFile file) async {
    final Directory appDir = await getApplicationDocumentsDirectory();
    final newFile = await File(file.path).copy("${appDir.path}/${file.name}");
    await PreferencesManager().setString("imagePath", newFile.path);
  }
}
