import 'dart:math';

class CalculatorBrain {
  final double height;
  final double weight;

  CalculatorBrain({required this.height, required this.weight});

  late double _bmi;

  String calculateBMI() {
    _bmi = weight / pow(height / 100, 2);
    return _bmi.toStringAsFixed(1);
  }

  String getResult() {
    if (_bmi >= 25) {
      return 'Thừa cân';
    } else if (_bmi > 18.5) {
      return 'Bình thường';
    } else {
      return 'Gầy';
    }
  }

  String getInterpretation() {
    if (_bmi >= 25) {
      return 'Bạn đang có cân nặng cao hơn mức bình thường. Hãy tập luyện nhiều hơn!';
    } else if (_bmi > 18.5) {
      return 'Bạn có cân nặng lý tưởng. Rất tốt!';
    } else {
      return 'Bạn đang dưới cân. Hãy ăn uống đầy đủ hơn!';
    }
  }
}
