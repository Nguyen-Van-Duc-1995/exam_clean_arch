import 'package:bloc1/exam/domain/entity/text_value.dart';
import 'package:bloc1/exam/domain/repository/text_repository.dart';

class FakeTextRepository implements TextRepository {
  @override
  Future<TextValue> transform(TextValue input) async {
    await Future.delayed(Duration(milliseconds: 300));
    return TextValue('${input.value.toUpperCase()} ✨');
  }
}
