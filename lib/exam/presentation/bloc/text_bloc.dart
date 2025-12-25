import 'package:bloc1/exam/domain/usecase/transform_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TextBloc extends Cubit<String> {
  final TransformText transformText;

  TextBloc(this.transformText) : super('');

  Future<void> submit(String text) async {
    final result = await transformText(text);
    emit(result.value);
  }
}
