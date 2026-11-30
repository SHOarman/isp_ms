import 'package:flutter/material.dart';
import 'package:isp_ms/core/theme/app_theme.dart';
import 'package:isp_ms/presention/home/home_page.dart';

void main() {
  runApp(const IspMsApp());
}

/// Root widget for MS SJ Enterprise ISP Website.
class IspMsApp extends StatelessWidget {
  const IspMsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MS SJ ENTERPRISE | ISP',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: HomePage(),
    );
  }
}
