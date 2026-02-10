abstract class Selector <S, T> {
  T? _lastValue;

  /// Compute the meaning from state
  T select(S state);

  /// Returns true if the meaning changed
  bool update(S state) {
    final next = select(state);
    if (next == _lastValue) return false;
    _lastValue = next;
    return true;
  }

  T? get value => _lastValue;

  void reset() {
    _lastValue = null;
  }
}