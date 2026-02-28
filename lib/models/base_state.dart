import 'package:freezed_annotation/freezed_annotation.dart';

part 'base_state.freezed.dart';

@freezed
abstract class BaseState<T> with _$BaseState<T> {
  const factory BaseState.init() = _init;

  const factory BaseState.loading() = _loading;

  const factory BaseState.data({required T data}) = _data;

  const factory BaseState.error({required String reason}) = _error;
}