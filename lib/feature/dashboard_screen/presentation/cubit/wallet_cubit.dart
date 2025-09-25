import 'package:flutter_bloc/flutter_bloc.dart';

class WalletCubit extends Cubit<bool> {
  WalletCubit() : super(true);

  void toggleVisibility() => emit(!state);
}
