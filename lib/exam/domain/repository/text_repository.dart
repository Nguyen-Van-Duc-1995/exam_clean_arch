import 'package:bloc1/exam/domain/entity/text_value.dart';

abstract class TextRepository {
  Future<TextValue> transform(TextValue input);
}
