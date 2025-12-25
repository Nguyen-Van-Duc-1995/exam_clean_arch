import 'package:bloc1/exam/domain/usecase/transform_text.dart';
import 'package:bloc1/exam/presentation/bloc/text_transform_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TextTransformCubit extends Cubit<TextTransformState> {
  final TransformText transformText;

  TextTransformCubit(this.transformText) : super(TextTransformInitial());

  Future<void> submit(String text) async {
    emit(TextTransformLoading());
    try {
      final result = await transformText(text);
      emit(TextTransformSuccess(result.value));
    } catch (e) {
      emit(TextTransformError('Something went wrong'));
    }
  }
}
