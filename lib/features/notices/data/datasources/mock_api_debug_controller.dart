import 'package:flutter/foundation.dart';

enum MockDelayMode {
  normal(Duration(milliseconds: 500)),
  slow(Duration(seconds: 5));

  final Duration duration;
  const MockDelayMode(this.duration);
}

class MockApiDebugController {
  final VoidCallback? onUpdate;

  MockDelayMode _delayMode = MockDelayMode.normal;
  bool _failNextLoadOnce = false;
  bool _failNextSaveOnce = false;
  bool _simulateEmptyResponse = false;

  MockApiDebugController({this.onUpdate});

  MockDelayMode get delayMode => _delayMode;
  set delayMode(MockDelayMode value) {
    if (_delayMode != value) {
      _delayMode = value;
      onUpdate?.call();
    }
  }

  bool get failNextLoadOnce => _failNextLoadOnce;
  set failNextLoadOnce(bool value) {
    if (_failNextLoadOnce != value) {
      _failNextLoadOnce = value;
      onUpdate?.call();
    }
  }

  bool get failNextSaveOnce => _failNextSaveOnce;
  set failNextSaveOnce(bool value) {
    if (_failNextSaveOnce != value) {
      _failNextSaveOnce = value;
      onUpdate?.call();
    }
  }

  bool get simulateEmptyResponse => _simulateEmptyResponse;
  set simulateEmptyResponse(bool value) {
    if (_simulateEmptyResponse != value) {
      _simulateEmptyResponse = value;
      onUpdate?.call();
    }
  }

  void reset() {
    _delayMode = MockDelayMode.normal;
    _failNextLoadOnce = false;
    _failNextSaveOnce = false;
    _simulateEmptyResponse = false;
    onUpdate?.call();
  }
}
