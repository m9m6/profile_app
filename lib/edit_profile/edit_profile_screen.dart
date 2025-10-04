import 'package:flutter/material.dart';
import 'package:profile_app/model/text_form_field_model.dart';
import 'package:profile_app/styles/app_assets.dart';
import 'package:profile_app/styles/app_styles.dart';

import '../custom_wedgits/profile_picture.dart';
import '../custom_wedgits/text_form_field.dart';
import '../profile_sections_widgets/profile_screen.dart';

class EditProfileScreen extends StatelessWidget {
  EditProfileScreen({super.key});


  List<TextFormFieldModel> itemsList = [
    TextFormFieldModel(
      heading: 'First Name',
      isIcon: false,
      hintText: 'Sabrina',
    ),
    TextFormFieldModel(heading: 'Last Name', isIcon: false, hintText: 'Aryan'),
    TextFormFieldModel(
      heading: 'Username',
      isIcon: false,
      hintText: '@Sabrina',
    ),
    TextFormFieldModel(
      heading: 'Username',
      isIcon: false,
      hintText: '@Sabrina',
    ),
    TextFormFieldModel(
      heading: 'Email',
      isIcon: false,
      hintText: '@SabrinaAry208@gmailcom',
    ),
    TextFormFieldModel(
      heading: 'Phone Number',
      isIcon: true,
      hintText: '+256 904 6470  ',
    ),
    TextFormFieldModel(heading: null, isIcon: true, hintText: 'Birth'),
    TextFormFieldModel(heading: null, isIcon: true, hintText: 'Gender'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: 203,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF711D1D),
                  Color.fromRGBO(83, 25, 25, 0.632669),
                  Color.fromRGBO(217, 217, 217, 0),
                ],
                stops: [0.0, 0.3673, 1.0],
              ),
            ),
          ),

          Align(
            alignment: Alignment.topRight,
            child: Image.asset(AppAssets.editProfileBG2, fit: BoxFit.contain),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 16, top: 16),
              child: InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  width: 22,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.black12,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ),
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 393,
                height: 750,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(40),
                    topLeft: Radius.circular(40),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.only(top: 140),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 261,
                    height: 590,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Edit Profile',
                          style: AppStyles.userDisplayNameText.copyWith(
                            fontSize: 25,
                          ),
                        ),
                        SizedBox(height: 15),

                        Expanded(
                          child: ListView.separated(
                            padding: EdgeInsets.zero,
                            itemCount: itemsList.length,
                            itemBuilder: (BuildContext context, int index) {
                              return index == 7
                                  ? Column(
                                      children: [
                                        CustomTextFormField(
                                          itemTFFM: itemsList[index],
                                        ),
                                        Divider(
                                          color: Colors.black,
                                          thickness: 1,
                                        ),
                                      ],
                                    )
                                  : CustomTextFormField(
                                      itemTFFM: itemsList[index],
                                    );
                            },
                            separatorBuilder:
                                (BuildContext context, int index) {
                                  if (index == 9) {
                                    return SizedBox(width: 0);
                                  } else {
                                    return SizedBox(width: 0);
                                  }
                                },
                          ),
                        ),

                        SizedBox(
                          width: 261,
                          height: 36,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xff124A7D),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              elevation: 4,
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ProfileScreen(),
                                ),
                              );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Change Password',
                                  style: AppStyles.itemsText.copyWith(
                                    fontSize: 12,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Icon(Icons.lock, color: Colors.white, size: 15),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          Container(
            alignment: Alignment.topCenter,
            padding: const EdgeInsets.only(top: 90),
            child: profilePicture(
              color: Color(0xff124A7D),
              icon: AppAssets.editProfileIcon,
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:profile_app/styles/app_assets.dart';
//
// class EditProfileScreen extends StatelessWidget {
//   const EditProfileScreen({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Expanded(
//         child: Stack(
//           children: [
//             Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 Image.asset(AppAssets.editProfileBG, fit: BoxFit.fill),
//               ],
//             ),
//
//             Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 SizedBox(height: 61,width: 66,),
//                 InkWell(
//                   onTap: (){
//                     Navigator.pop(context);
//                   },
//                   child: Container(
//                     width: 22,
//                     height: 38,
//                     decoration: BoxDecoration(
//                       color: Colors.white30,
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     child: Icon(
//                       Icons.arrow_back_ios_new,
//                       color: Colors.white,
//                       size: 16,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// profilePicture(color: Colors.white, icon: AppAssets.cameraIcon,),
