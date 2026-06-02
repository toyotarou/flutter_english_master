import '../extensions/extensions.dart';

class EnglishWordModel {

  EnglishWordModel({
    required this.id,
    required this.grade,
    required this.english,
    required this.japanese,
    required this.partOfSpeech,
  });

  factory EnglishWordModel.fromJson(Map<String, dynamic> json) {
    return EnglishWordModel(
      id: (json['id'] != null) ? json['id'].toString().toInt() : 0,
      grade: json['grade']?.toString() ?? '',
      english: json['english']?.toString() ?? '',
      japanese: json['japanese']?.toString() ?? '',
      partOfSpeech: json['part_of_speech']?.toString(),
    );
  }
  final int id;
  final String grade;
  final String english;
  final String japanese;
  final String? partOfSpeech;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'id': id, 'grade': grade, 'english': english, 'japanese': japanese, 'part_of_speech': partOfSpeech};
  }
}
