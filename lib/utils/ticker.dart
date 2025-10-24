class Ticker {
  final void Function(Duration) onTick;
  Duration _elapsed = Duration.zero;
  bool _isActive = false;

  Ticker(this.onTick);

  void start() async {
    _isActive = true;
    final start = DateTime.now();
    while (_isActive) {
      await Future.delayed(const Duration(milliseconds: 100));
      _elapsed = DateTime.now().difference(start);
      onTick(_elapsed);
    }
  }

  void stop() {
    _isActive = false;
  }

  void dispose() {
    _isActive = false;
  }
}
