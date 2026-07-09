import 'package:flutter/material.dart';
import 'package:tasky/core/helper/custom_text_form_field.dart';
import '../../services/preferences_manager.dart';

class UserDetailsScreen extends StatefulWidget {
  UserDetailsScreen({super.key});

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController bioController = TextEditingController();
  String userName = "";
  String motivationQuote = "";
  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _getUserDetails();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _key,
          child: Column(
            children: [
              CustomTextFormField(
                controller: userNameController,
                hintText: "Usama Elgendy",
                title: "User Name",
                validator: (String? value) {
                  if (value == null || value.isEmpty) {
                    return "This Field is Required";
                  }
                },
              ),
              SizedBox(height: 20),
              CustomTextFormField(
                controller: bioController,
                hintText: "One task at a time. One step closer.",
                maxLines: 5,
                title: "Motivation Quote",
              ),
              Spacer(),
              ElevatedButton(
                onPressed: () async {
                  if (_key.currentState!.validate()) {
                    await PreferencesManager().setString(
                      "userName",
                      userNameController.text,
                    );
                    await PreferencesManager().setString(
                      "motivation_quote",
                      bioController.text,
                    );
                    Navigator.pop(context, true);
                  }
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(MediaQuery.of(context).size.width, 40),
                ),
                child: Text("Save Changes"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _getUserDetails() async {
    userName = PreferencesManager().getString("userName") ?? "";
    motivationQuote =
        PreferencesManager().getString("motivation_quote") ??
        "One task at a time. One step closer.";
    print(userName);
    print(motivationQuote);
    setState(() {});
    userNameController.text = userName;
    bioController.text = motivationQuote;
  }
}
