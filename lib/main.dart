import 'package:bloc1/exam/data/repositories/fake_text_repository.dart';
import 'package:bloc1/exam/domain/usecase/transform_text.dart';
import 'package:bloc1/exam/presentation/bloc/text_transform_cubit.dart';
import 'package:bloc1/exam/presentation/pages/text_transform_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  Bloc.observer = const AppBlocObserver();
  runApp(const App());
}

/// Observes all bloc/cubit changes (giữ nguyên của bạn)
class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    if (bloc is Cubit) {
      print(change);
    }
  }
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        // ---- Dependency wiring ----
        final repository = FakeTextRepository();
        final useCase = TransformText(repository);

        return TextTransformCubit(useCase);
      },
      child: const AppView(),
    );
  }
}

class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: TextTransformPage());
  }
}
