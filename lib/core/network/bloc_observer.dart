import 'package:flutter_bloc/flutter_bloc.dart';

class SimpleBlocObserver extends BlocObserver {
  @override
  void onTransition(Bloc bloc, Transition transition) {
    super.onTransition(bloc, transition);
    // ✅ This works for ALL Blocs regardless of what properties they have
    print('BLOC: ${bloc.runtimeType}');
    print('FROM: ${transition.currentState}');
    print('TO: ${transition.nextState}');
  }
}
