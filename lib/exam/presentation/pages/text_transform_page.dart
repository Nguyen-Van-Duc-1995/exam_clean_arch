import 'package:bloc1/exam/presentation/bloc/text_transform_cubit.dart';
import 'package:bloc1/exam/presentation/bloc/text_transform_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TextTransformPage extends StatelessWidget {
  TextTransformPage({super.key});

  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Text Transform')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<TextTransformCubit, TextTransformState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(controller: _controller),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: state is TextTransformLoading
                      ? null
                      : () => context.read<TextTransformCubit>().submit(
                          _controller.text,
                        ),
                  child: const Text('Transform'),
                ),
                const SizedBox(height: 24),
                if (state is TextTransformLoading)
                  const CircularProgressIndicator(),
                if (state is TextTransformSuccess) Text(state.result),
                if (state is TextTransformError)
                  Text(
                    state.message,
                    style: const TextStyle(color: Colors.red),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
