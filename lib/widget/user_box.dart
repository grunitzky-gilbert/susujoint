import 'package:flutter/material.dart';

import '../model/user_model.dart';
import 'avatar_image.dart';

class UserBox extends StatelessWidget {
  const UserBox({
    Key? key,
    required this.user,
    this.isSVG = false,
    this.width = 55,
    this.height = 55,
  }) : super(key: key);

  final user_model user;
  final double width;
  final double height;
  final bool isSVG;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AvatarImage(
          user.user_photo,
          isSVG: isSVG,
          width: width,
          height: height,
        ),
        const SizedBox(
          height: 8,
        ),
        Text(
          user.user_name,
          style: TextStyle(fontWeight: FontWeight.w500),
        )
      ],
    );
  }
}
