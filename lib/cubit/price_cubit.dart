import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../service/PriceStreamService.dart';

class PriceCubit extends Cubit<String> {
  StreamSubscription? _subscription;

  PriceCubit() : super('-');

  void start() {
    PriceStreamService.instance.start();
    _subscription = PriceStreamService.instance.stream.listen((price) {
      emit('Price: ${price.toStringAsFixed(2)}');
    });
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}