import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locked_in/core/services/injection.dart';
import 'package:locked_in/features/auth/domain/usecases/delete_account_usecase.dart';

enum DeleteAccountStatus { initial, loading, success, error }

class DeleteAccountState {
  final DeleteAccountStatus status;
  final String? errorMessage;

  DeleteAccountState({
    this.status = DeleteAccountStatus.initial,
    this.errorMessage,
  });

  DeleteAccountState copyWith({
    DeleteAccountStatus? status,
    String? errorMessage,
  }) {
    return DeleteAccountState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class DeleteAccountNotifier extends StateNotifier<DeleteAccountState> {
  final DeleteAccountUseCase _deleteAccountUseCase;

  DeleteAccountNotifier(this._deleteAccountUseCase)
      : super(DeleteAccountState());

  Future<bool> deleteAccount(String password) async {
    state = state.copyWith(status: DeleteAccountStatus.loading);

    final result = await _deleteAccountUseCase(password);

    return result.fold(
      (failure) {
        state = state.copyWith(
          status: DeleteAccountStatus.error,
          errorMessage: failure.message,
        );
        return false;
      },
      (_) {
        state = state.copyWith(status: DeleteAccountStatus.success);
        return true;
      },
    );
  }

  void reset() {
    state = DeleteAccountState();
  }
}

final deleteAccountProvider =
    StateNotifierProvider<DeleteAccountNotifier, DeleteAccountState>((ref) {
  return DeleteAccountNotifier(getIt<DeleteAccountUseCase>());
});
