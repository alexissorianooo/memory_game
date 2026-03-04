import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_game/presentation/cubit/block_item_cubit.dart';
import 'package:memory_game/presentation/widgets/block.dart';

class GameSection extends StatelessWidget {
  const GameSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BlockItemCubit, BlockItemState>(
      builder: (context, state) {
        return GridView.builder(
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          itemCount: 16, // Example number of cards
          itemBuilder: (context, index) {
            return Block(
              key: ValueKey(index),
              index: index,
              value: state.blocks[index].value,
              isFlipped: state.blocks[index].status,
            );
          },
        );
      },
    );
  }
}
