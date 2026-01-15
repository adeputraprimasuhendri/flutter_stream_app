import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/ticker.dart';
import '../service/BinanceWebSocketService.dart';

class BinanceCubit extends Cubit<Map<String, Ticker>> {
  static const symbols = ['BTCUSDT', 'SUIUSDT', 'BNBUSDT'];
  StreamSubscription? _subscription;

  BinanceCubit() : super({});

  void start() {
    BinanceWebSocketService.instance.start();
    _subscription = BinanceWebSocketService.instance.stream.listen((data) {
      final tickers = Map<String, Ticker>.from(state);
      for (var item in data as List) {
        final ticker = Ticker.fromJson(item);
        if (symbols.contains(ticker.symbol)) {
          tickers[ticker.symbol] = ticker;
        }
      }
      emit(tickers);
    });
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}