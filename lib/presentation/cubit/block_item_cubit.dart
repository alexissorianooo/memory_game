import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:memory_game/core/enums/block_status.dart';
import 'package:memory_game/core/enums/game_status.dart';
import 'package:memory_game/data/block_model.dart';

part 'block_item_state.dart';
part 'block_item_cubit.freezed.dart';

class BlockItemCubit extends Cubit<BlockItemState> {
  BlockItemCubit() : super(BlockItemState.initial());
  var flippedBlocks = 0;
  var flippedBlockIndices = <int>[];
  var blocks = [
    BlockModel.mock(1),
    BlockModel.mock(2),
    BlockModel.mock(3),
    BlockModel.mock(4),
    BlockModel.mock(5),
    BlockModel.mock(6),
    BlockModel.mock(7),
    BlockModel.mock(8),
    BlockModel.mock(1),
    BlockModel.mock(2),
    BlockModel.mock(3),
    BlockModel.mock(4),
    BlockModel.mock(5),
    BlockModel.mock(6),
    BlockModel.mock(7),
    BlockModel.mock(8)
  ];

  void initializeGame() {
    var shuffledBlocks = List<BlockModel>.from(blocks)..shuffle();
    blocks = shuffledBlocks; // update the hardCoded list
    emit(state.copyWith(
      blocks: shuffledBlocks,
      gameStatus: GameStatus.started,
    ));
  }

  void resetGame() {
    var resetBlocks = List<BlockModel>.from(blocks)
        .map((block) => block.copyWith(status: BlockStatus.initial))
        .toList();
    blocks = resetBlocks..shuffle(); // update the hardCoded list
    flippedBlockIndices.clear();
    emit(state.copyWith(blocks: resetBlocks, gameStatus: GameStatus.started));
  }

  void blockTap(int index) {
    print(
        'Flipping block at index: $index, value: ${blocks[index].value}, status: ${blocks[index].status}');
    if (_limitReached()) {
      _flipBackBlocks();
      _flipBlock(index);
    } else {
      _flipBlock(index);
      _checkForMatch();
    }
    // _checkForMatch();
  }

  bool _limitReached() {
    return flippedBlockIndices.length >= 2;
  }

  void _flipBlock(int index) {
    var updatedBlocks = List<BlockModel>.from(blocks);
    var block = updatedBlocks[index];
    if (block.status == BlockStatus.initial) {
      updatedBlocks[index] = block.copyWith(status: BlockStatus.flipped);
      flippedBlockIndices.add(index);
    } else if (block.status == BlockStatus.flipped) {
      updatedBlocks[index] = block.copyWith(status: BlockStatus.initial);
      flippedBlockIndices.remove(index);
    }
    print('flippedBlockIndices: $flippedBlockIndices');
    blocks = updatedBlocks; // update the hardCoded list
    emit(state.copyWith(blocks: updatedBlocks));
  }

  void _flipBackBlocks() {
    var updatedBlocks = List<BlockModel>.from(blocks);
    for (var index in flippedBlockIndices) {
      var block = updatedBlocks[index];
      updatedBlocks[index] = block.copyWith(status: BlockStatus.initial);
    }
    flippedBlockIndices.clear();
    blocks = updatedBlocks;
    emit(state.copyWith(blocks: updatedBlocks));
  }

  void _checkForMatch() {
    var updatedBlocks = List<BlockModel>.from(blocks);
    if (flippedBlockIndices.length == 2) {
      var firstIndex = flippedBlockIndices[0];
      var secondIndex = flippedBlockIndices[1];
      var firstBlock = updatedBlocks[firstIndex];
      var secondBlock = updatedBlocks[secondIndex];
      if (firstBlock.value == secondBlock.value) {
        print('Match found!');
        updatedBlocks[firstIndex] =
            updatedBlocks[firstIndex].copyWith(status: BlockStatus.matched);
        updatedBlocks[secondIndex] =
            updatedBlocks[secondIndex].copyWith(status: BlockStatus.matched);
        blocks = updatedBlocks; // update the hardCoded list
        flippedBlockIndices.clear();
        emit(state.copyWith(blocks: updatedBlocks));
        _gameStatusCheck();
      }
    }
  }

  void _gameStatusCheck() {
    if (blocks.every((block) => block.status == BlockStatus.matched)) {
      emit(state.copyWith(gameStatus: GameStatus.finished));
    }
  }
}
