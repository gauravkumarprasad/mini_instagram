import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider/feed_provider.dart';
import 'screens/home_screen.dart';

void main() {

  runApp(
    ChangeNotifierProvider(
      create: (_) => FeedProvider(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomeScreen(),
      ),
    ),
  );

}