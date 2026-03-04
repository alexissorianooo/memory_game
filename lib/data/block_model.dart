import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:memory_game/core/enums/block_status.dart';

part 'block_model.freezed.dart';

@freezed
abstract class BlockModel with _$BlockModel {
  const factory BlockModel({
    required int value,
    required BlockStatus status,
  }) = _BlockModel;

  factory BlockModel.mock(int value) => BlockModel(
        value: value,
        status: BlockStatus.initial,
      );
}
