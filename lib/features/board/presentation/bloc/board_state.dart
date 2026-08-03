import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../projects/domain/entities/project_entity.dart';
import '../../domain/entities/board_entity.dart';

part 'board_state.freezed.dart';

@freezed
sealed class BoardState with _$BoardState {
  const factory BoardState.loading() = BoardLoading;

  /// Now carries the PROJECT alongside the board:
  /// - project.members drives the members sheet + assignee picker
  /// - add/remove member actions replace `project` with the updated entity
  ///   returned by the use case
  const factory BoardState.loaded({
    required BoardEntity board,
    required ProjectEntity project,
    @Default(false) bool actionInProgress,
    String? actionError,
  }) = BoardLoaded;

  const factory BoardState.error(String message) = BoardError;
}