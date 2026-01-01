import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/screens/search_page/search_screen.dart';
import 'package:news_app/screens/search_result/search_result.dart';
import 'package:news_app/screens/splash/splash.dart';

import 'home_cubit.dart';
import 'screens/main_page/main_screen.dart';
import 'screens/new_details/news_details.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) {return HomeCubit();
      },
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home:  SplashScreen(),
      ),
    );
  }
}
