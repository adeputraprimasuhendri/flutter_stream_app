import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/binance_cubit.dart';
import '../model/ticker.dart';

class CryptoPage extends StatelessWidget {
  const CryptoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BinanceCubit()..start(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Websocket Stream"),
        ),
        body: ListView.builder(
          itemCount: BinanceCubit.symbols.length,
          itemBuilder: (context, index) {
            final symbol = BinanceCubit.symbols[index];
            return ListTile(
              title: Text(symbol),
              trailing: _PriceText(symbol: symbol),
            );
          },
        ),
      ),
    );
  }
}

class _PriceText extends StatelessWidget {
  final String symbol;
  const _PriceText({required this.symbol});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<BinanceCubit, Map<String, Ticker>, Ticker?>(
      selector: (state) => state[symbol],
      builder: (context, ticker) {
        if (ticker == null) return const Text('-');
        
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(ticker.price.toString()),
            Text(
              ticker.volume.toString(),
              style: TextStyle(
                color: ticker.isPositive ? Colors.green : Colors.red,
                fontSize: 12,
              ),
            ),
          ],
        );
      },
    );
  }
}