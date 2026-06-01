import 'package:flutter_riverpod/flutter_riverpod.dart';

class BottomNavProvider extends Notifier<int> {

  @override
  int build() {
    return 0;
  }

  void changeIndex(int index) {
    state = index;
  }
}

final bottomNavProvider =
    NotifierProvider<
      BottomNavProvider,
      int
    >(
      BottomNavProvider.new,
    );