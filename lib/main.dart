import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:p8/models/theme_provider.dart';
import 'package:p8/models/user_provider.dart';
import 'package:p8/screens/theme_setting.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, value, child) => MaterialApp(
          title: 'Theme + User Demo',
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: value.themeMode,
          debugShowCheckedModeBanner: false,
          home: ThemeSetting(),
        ),
      ),
    ),
  );
}