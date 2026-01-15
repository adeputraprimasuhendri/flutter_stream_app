import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';

class BinanceWebSocketService {
  BinanceWebSocketService._();
  static final instance = BinanceWebSocketService._();

  WebSocketChannel? _channel;
  StreamController<dynamic>? _controller;
  bool _isRunning = false;

  Stream<dynamic> get stream {
    _controller ??= StreamController<dynamic>.broadcast();
    return _controller!.stream;
  }

  void start() {
    if (_isRunning) return;
    _isRunning = true;
    _controller ??= StreamController<dynamic>.broadcast();

    _channel = WebSocketChannel.connect(
      Uri.parse('wss://stream.binance.com:9443/ws/!miniTicker@arr'),
    );

    _channel!.stream.listen(
      (event) => _controller?.add(jsonDecode(event as String)),
      onError: (error) => _controller?.addError(error),
      onDone: () => _isRunning = false,
    );
  }

  void stop() {
    _isRunning = false;
    _channel?.sink.close();
    _channel = null;
  }

  void dispose() {
    stop();
    _controller?.close();
    _controller = null;
  }
}