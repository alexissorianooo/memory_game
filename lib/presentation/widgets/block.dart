import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_game/core/enums/block_status.dart';
import 'package:memory_game/presentation/cubit/block_item_cubit.dart';

class Block extends StatelessWidget {
  const Block(
      {super.key,
      this.isFlipped = BlockStatus.initial,
      this.value,
      this.index = 0});

  final BlockStatus isFlipped;
  final int? value;
  final int index;

  @override
  Widget build(BuildContext context) {
    var blockColor = switch (isFlipped) {
      BlockStatus.initial => const Color(0xFFF7D488),
      BlockStatus.flipped => const Color(0xFFF9A03F),
      BlockStatus.matched => const Color(0xFFE9F7CA),
    };

    return GestureDetector(
      onTap: () {
        context.read<BlockItemCubit>().blockTap(index);
      },
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: blockColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            isFlipped == BlockStatus.initial ? '' : '$value',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isFlipped == BlockStatus.matched
                  ? Colors.black
                  : Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
