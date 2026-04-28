import 'package:flutter/material.dart';
import 'package:news_app/home/drawer/widget/app_config_item.dart';
import 'package:news_app/home/drawer/widget/drawer_item.dart';
import 'package:news_app/home/providers/app_theme_provider.dart';
import 'package:news_app/utils/app_assets.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_styles.dart';
import 'package:provider/provider.dart';

class HomeDrawer extends StatefulWidget {
   final VoidCallback onDrawerItemClick;
  const HomeDrawer({super.key, required this.onDrawerItemClick});

  @override
  State<HomeDrawer> createState() => _HomeDrawerState();
}

class _HomeDrawerState extends State<HomeDrawer> {
  @override
  Widget build(BuildContext context) {
final appThemeProvider = Provider.of<AppThemeProvider>(context);
String currentTheme = appThemeProvider.isDarkMode()? 'Dark' : 'Light';
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: height*0.2,
          color: AppColors.whiteColor,
          alignment: Alignment.center,
          child: Text('News App',style: AppStyles.medium24Black,),
        ),
        InkWell(
          onTap: () {
            widget.onDrawerItemClick();
          },
          child: DrawerItem(iconName: AppAssets.homeIcon,
              text: 'Go To Home'),
        ),
        Divider(
          color: AppColors.whiteColor,
          indent: width*0.04,
          endIndent: width*0.04,
        ),
        DrawerItem(iconName: AppAssets.themeIcon,
            text: 'Theme'),
        InkWell(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  final appThemeProvider = Provider.of<AppThemeProvider>(context, listen: false);
                  return AlertDialog(
                    title: const Text('Select Theme'),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          leading: const Icon(Icons.light_mode_outlined),
                          title: const Text('Light'),
                          onTap: () {
                            appThemeProvider.changeTheme(ThemeMode.light);
                            Navigator.pop(context);
                          },
                        ),
                        ListTile(
                          leading: const Icon(Icons.dark_mode_outlined),
                          title: const Text('Dark'),
                          onTap: () {
                            appThemeProvider.changeTheme(ThemeMode.dark);
                            Navigator.pop(context);
                          },
                        ),
                      ],
                    ),
                  );
                },
              );
            },
            child: AppConfigItem(name: currentTheme)),
        SizedBox(height: height*0.02,),
        Divider(
          color: AppColors.whiteColor,
          indent: width*0.04,
          endIndent: width*0.04,
        ),
        DrawerItem(iconName: AppAssets.languageIcon,
            text: 'Language'),
        AppConfigItem(name: 'English'),
      ],
    );
  }
}
