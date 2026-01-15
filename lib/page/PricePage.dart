import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/price_cubit.dart';

class PricePage extends StatelessWidget {
  const PricePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PriceCubit()..start(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Sample Price"),
        ),
        body: Center(
          child: BlocBuilder<PriceCubit, String>(
            builder: (context, price) {
              return Text(
                price,
                style: const TextStyle(fontSize: 24),
              );
            },
          ),
        ),
      ),
    );
  }
}