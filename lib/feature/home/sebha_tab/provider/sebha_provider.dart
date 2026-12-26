import 'package:material_ui/material_ui.dart';

class SebhaProvider extends ChangeNotifier {
  int counter = 0;
  List<String> tasbeehs = ['سبحان الله', 'الحمد لله', 'الله أكبر'];

  int currentTasbeehIndex = 0;
  int angle = 0;

  void incrementCounter() {
    counter++;
    angle += 16;

    if (counter == 33) {
      counter = 0;
      currentTasbeehIndex++;
      if (currentTasbeehIndex == tasbeehs.length) {
        currentTasbeehIndex = 0;
      }
    }

    notifyListeners();
  }
}
