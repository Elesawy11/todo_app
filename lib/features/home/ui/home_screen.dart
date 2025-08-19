import 'package:flutter/material.dart';
import 'widgets/custom_action_button.dart';
import 'widgets/home_screen_body.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      floatingActionButton: CustomActionButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: HomeScreenBody(),
    );
  }
}
