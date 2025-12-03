import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:playground_bloc/bloc/my_bloc.dart';
import 'package:playground_bloc/bloc/my_event.dart';

class MyScreen extends StatefulWidget {
  const MyScreen({super.key});

  @override
  State<MyScreen> createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MyBloc>().add(LoadProducts(page: 1));
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
