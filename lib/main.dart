import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fresh_land/home.dart';
import 'package:fresh_land/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return MaterialApp(
          theme: ThemeData(splashColor: Colors.transparent),
          home: Home(),
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',

          //
        );
      },
    );
  }
}
