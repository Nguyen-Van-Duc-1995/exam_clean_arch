class TextValue {
  final String value;

  TextValue(this.value) {
    if (value.isEmpty) {
      throw Exception('Text cannot be empty');
    }
  }
}
