sealed class TextTransformState {}

class TextTransformInitial extends TextTransformState {}

class TextTransformLoading extends TextTransformState {}

class TextTransformSuccess extends TextTransformState {
  final String result;
  TextTransformSuccess(this.result);
}

class TextTransformError extends TextTransformState {
  final String message;
  TextTransformError(this.message);
}
