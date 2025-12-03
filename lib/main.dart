import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:playground_bloc/bloc/my_bloc.dart';
import 'package:playground_bloc/data/repository.dart';
import 'package:playground_bloc/my_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: RepositoryProvider(
        create: (context) => Repository(),
        child: MyAppContent(),
      ),
    );
  }
}

class MyAppContent extends StatefulWidget {
  const MyAppContent({super.key});

  @override
  State<MyAppContent> createState() => _MyAppContentState();
}

class _MyAppContentState extends State<MyAppContent> {
  @override
  Widget build(BuildContext context) {
    final repo = RepositoryProvider.of<Repository>(context);
    return BlocProvider(
      create: (context) => MyBloc(repository: repo),
      child: MyScreen(),
    );
  }
}
