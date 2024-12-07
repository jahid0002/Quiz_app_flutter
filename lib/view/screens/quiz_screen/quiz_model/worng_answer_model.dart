class WrongAnswerModel {
  final String _mainId;   // Private field
  final String questionId;
  final String performAnswer;

  WrongAnswerModel({
    required String mainId,
    required this.questionId,
    required this.performAnswer,
  }) : _mainId = mainId;

  // Getter for _mainId
  String get mainId => _mainId;

  // Convert the object to a Map with additional validation
  Map<String, dynamic> toJson() {
    return {
      'mainId': _mainId.isNotEmpty ? _mainId : '',
      'questionId': questionId.isNotEmpty ? questionId : '',
      'performAnswer': performAnswer.isNotEmpty ? performAnswer : '',
    };
  }

  // Create an object from a Map
  factory WrongAnswerModel.fromJson(Map<String, dynamic> json) {
    return WrongAnswerModel(
      mainId: json['mainId'] ?? '',   // Fallback to empty string if null
      questionId: json['questionId'] ?? '',
      performAnswer: json['performAnswer'] ?? '',
    );
  }
}
