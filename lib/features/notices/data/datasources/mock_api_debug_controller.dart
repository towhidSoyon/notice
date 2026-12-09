enum MockDelayMode {
  normal(Duration(milliseconds: 500)),
  slow(Duration(seconds: 5));

  final Duration duration;
  const MockDelayMode(this.duration);
}

class MockApiDebugController {
  MockDelayMode delayMode = MockDelayMode.normal;
  bool failNextLoadOnce = false;
  bool failNextSaveOnce = false;
  bool simulateEmptyResponse = false;

  void reset() {
    delayMode = MockDelayMode.normal;
    failNextLoadOnce = false;
    failNextSaveOnce = false;
    simulateEmptyResponse = false;
  }
}
