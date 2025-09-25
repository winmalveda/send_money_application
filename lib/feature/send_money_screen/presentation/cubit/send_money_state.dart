import 'package:equatable/equatable.dart';

abstract class SendMoneyState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SendMoneyInitial extends SendMoneyState {}

class SendMoneyLoading extends SendMoneyState {}

class SendMoneySuccess extends SendMoneyState {}

class SendMoneyError extends SendMoneyState {
  final String message;

  SendMoneyError(this.message);

  @override
  List<Object?> get props => [message];
}
