import 'package:flutter/material.dart';

import '../custom_wedgits/profile_picture.dart';
import '../styles/app_assets.dart';
import '../styles/app_styles.dart';

class ProfileSection extends StatelessWidget {
  const ProfileSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        profilePicture(color: Colors.white, icon: AppAssets.cameraIcon,),
        SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(height: 40,),
            Text(
              'Sabrina Aryan',
              style: AppStyles.userDisplayNameText,
            ),
            Text(
              'SabrinaAry208@gmailcom',
              style: AppStyles.itemsText,
            ),
            SizedBox(height: 13),
            GestureDetector(
              onTap: () {
                print(' edit profile works cilckable');
              },
              child: Container(
                width: 94,
                height: 23,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(5),

                ),
                child: Center(
                  child: Text(
                    'Edit Profile',
                    style: AppStyles.itemsText.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    )
    ;
  }
}
