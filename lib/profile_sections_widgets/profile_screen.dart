import 'package:flutter/material.dart';
import 'package:profile_app/model/items.dart';
import 'package:profile_app/styles/app_assets.dart';
import 'package:profile_app/styles/app_styles.dart';
import 'package:profile_app/profile_sections_widgets/items_section.dart';
import 'package:profile_app/profile_sections_widgets/profile_section.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({Key? key});

  List<ItemModel> itemsList = [
    ItemModel(icon: AppAssets.favIcon, title: 'Favourites'),
    ItemModel(icon: AppAssets.downloadsIcon, title: 'Downloads'),
    ItemModel(icon: AppAssets.languagesIcon, title: 'Languages'),
    ItemModel(icon: AppAssets.locationIcon, title: 'Location'),
    ItemModel(icon: AppAssets.subscriptionIcon, title: 'Subscription'),
    ItemModel(icon: AppAssets.displayIcon, title: 'Display'),
    ItemModel(icon: AppAssets.clearCacheIcon, title: 'Clear Cache'),
    ItemModel(icon: AppAssets.clearHistoryIcon, title: 'Clear History'),
    ItemModel(icon: AppAssets.logOutIcon, title: 'Log Out'),
  ];

  //lisف of item model w nbasy eldata //list view lazeeem
  // w hnb3tlha list of index

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 30),
        ),
        title: Center(child: Text('My Profile', style: AppStyles.appBarText)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(left: 18, right: 18),
            child: Icon(Icons.settings, color: Colors.black, size: 30),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            ProfileSection(),
            SizedBox(height: 38),
            Expanded(
              child: ListView.separated(
                itemCount: itemsList.length,
                itemBuilder: (BuildContext context, int index) {
                  return index == 8
                      ? Column(
                          children: [
                            ProfileItemWidget(item: itemsList[index]),
                            Divider(color: Colors.black, thickness: 1),
                          ],
                        )
                      : ProfileItemWidget(item: itemsList[index]);
                },
                separatorBuilder: (BuildContext context, int index) {
                  if (index == 1 || index == 5) {
                    return Divider(color: Colors.black, thickness: 1);
                  } else {
                    return SizedBox();
                  }
                },
              ),
            ),

            Text(
              'ver @2.2 by mariam',
              style: AppStyles.itemsText.copyWith(
                fontSize: 10,
                color: Colors.grey,
                fontWeight: FontWeight.w200,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ItemsCount(
//   showDividerAfterSection: true,
//   items: [
//     // ProfileItem(icon: AppAssets.favIcon, title: 'Favourites',),
//     // ProfileItem(icon: AppAssets.downloadsIcon, title: 'Downloads',),
//   ],
// ),
//
// ItemsCount(
//   showDividerAfterSection: true,
//   items: [
//     // ProfileItem(icon: AppAssets.languagesIcon, title: 'Languages',),
//     // ProfileItem(icon: AppAssets.locationIcon, title: 'Location'),
//     // ProfileItem(icon: AppAssets.subscriptionIcon, title: 'subscription',),
//     // ProfileItem(icon: AppAssets.displayIcon, title: 'display',),
//   ],
// ),
//
// ItemsCount(
//   showDividerAfterSection: true,
//   items: [
//     // ProfileItem(icon: AppAssets.clearCacheIcon, title: 'clear Cache',),
//     // ProfileItem(icon: AppAssets.clearHistoryIcon, title: 'clear History',),
//     // ProfileItem(icon: AppAssets.logOutIcon, title: 'log Out'),
//   ],
// ),
//
