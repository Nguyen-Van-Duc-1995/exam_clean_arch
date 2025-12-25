import 'package:bloc1/exam/domain/entity/text_value.dart';
import 'package:bloc1/exam/domain/repository/text_repository.dart';

class TransformText {
  final TextRepository repository;

  TransformText(this.repository);

  Future<TextValue> call(String rawText) async {
    final input = TextValue(rawText);
    return repository.transform(input);
  }
}
