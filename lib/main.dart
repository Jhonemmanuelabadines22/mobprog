import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'constants.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const NewsfeedApp());
}

class NewsfeedApp extends StatelessWidget {
  const NewsfeedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 915),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Newsfeed',
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFFF5F6F8),
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.facebookBlue,
            primary: AppColors.facebookBlue,
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
