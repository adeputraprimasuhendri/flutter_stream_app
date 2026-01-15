import 'dart:async';
import 'dart:math';

class PriceStreamService {
  PriceStreamService._();
  static final instance = PriceStreamService._();

  Timer? _timer;
  StreamController<double>? _controller;
  bool _isRunning = false;

  Stream<double> get stream {
    _controller ??= StreamController<double>.broadcast();
    return _controller!.stream;
  }

  void start() {
    if (_isRunning) return;
    _isRunning = true;
    _controller ??= StreamController<double>.broadcast();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final price = 1000 + Random().nextDouble() * 10;
      _controller?.add(price);
    });
  }

  void stop() {
    _isRunning = false;
    _timer?.cancel();
    _timer = null;
  }

  void dispose() {
    stop();
    _controller?.close();
    _controller = null;
  }
}