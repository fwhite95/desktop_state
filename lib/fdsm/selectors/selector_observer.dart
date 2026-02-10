import 'package:desktop_state/fdsm/selectors/selector.dart';

typedef SelectorListener = void Function();

class SelectorObserver<S> {
  final Selector<S, Object?> selector;
  final SelectorListener listener;

  SelectorObserver(this.selector, this.listener);
}
