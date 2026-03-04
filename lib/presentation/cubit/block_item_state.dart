part of 'block_item_cubit.dart';

@freezed
abstract class BlockItemState with _$BlockItemState {
  const factory BlockItemState({
    required List<BlockModel> blocks,
    required GameStatus gameStatus,
  }) = _BlockItemState;

  factory BlockItemState.initial() => const BlockItemState(
        blocks: [],
        gameStatus: GameStatus.initial,
      );
}
