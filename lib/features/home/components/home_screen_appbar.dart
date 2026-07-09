import 'dart:io';

import 'package:flutter/material.dart';

class HomeScreenAppBar extends StatelessWidget {
  const HomeScreenAppBar({
    super.key,
    required this.imagePath,
    required this.userName,
    required this.motivation_quote,
  });

  final String? imagePath;
  final String userName;
  final String motivation_quote;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleAvatar(
          child: Image(
            height: 42,
            width: 42,
            image: imagePath ==null ? AssetImage("lib/assets/images/person.png") : FileImage(File(imagePath!)),
          ),
        ),
        SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Good Evening ,$userName ",
              style: Theme.of(
                context,
              ).textTheme.displaySmall!.copyWith(fontSize: 16),
            ),
            Text(
              motivation_quote,
              style: Theme.of(
                context,
              ).textTheme.displaySmall!.copyWith(fontSize: 14),
            ),
          ],
        ),
        SizedBox(width: 8),
        IconButton(onPressed: () {}, icon: Icon(Icons.sunny, size: 34)),
      ],
    );
  }
}