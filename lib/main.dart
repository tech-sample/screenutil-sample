import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      // 디자인 시안 기준 (ex: iPhone X)
      minTextAdapt: true,
      // 폰트 자동 크기 대응
      splitScreenMode: true,
      // 분할 화면 대응
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: child,
        );
      },
      child: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // 화면 분기
    final isTablet = ScreenUtil().screenWidth >= 600;
    final isLandscape = ScreenUtil().orientation == Orientation.landscape;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isTablet ? "태블릿 화면" : "모바일 화면",
          style: TextStyle(fontSize: 20.sp),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          width: isTablet ? 300.w : 200.w,
          height: isTablet ? 150.h : 100.h,
          color: Colors.blue,
          alignment: Alignment.center,
          child: Text(
            isLandscape ? "가로 모드 (${ScreenUtil().screenWidth.toStringAsFixed(0)}px)" : "세로 모드 (${ScreenUtil().screenWidth.toStringAsFixed(0)}px)",
            style: TextStyle(
              fontSize: 16.sp,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
