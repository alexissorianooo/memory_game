import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_game/core/enums/game_status.dart';
import 'package:memory_game/presentation/cubit/block_item_cubit.dart';
import 'package:memory_game/presentation/pages/game_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BlockItemCubit(),
      child: const _HomePageView(),
    );
  }
}

class _HomePageView extends StatelessWidget {
  const _HomePageView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Memory Game'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: BlocBuilder<BlockItemCubit, BlockItemState>(
            builder: (context, state) => Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (state.gameStatus == GameStatus.initial)
                  _buildInitial(context),
                if (state.gameStatus == GameStatus.started) ..._buildStarted(),
                if (state.gameStatus == GameStatus.finished)
                  ..._buildFinished(context),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

extension on _HomePageView {
  Widget _buildInitial(BuildContext context) {
    return ElevatedButton(
      onPressed: () => context.read<BlockItemCubit>().initializeGame(),
      child: const Text('Start Game'),
    );
  }

  List<Widget> _buildStarted() {
    return [
      const Text(
        'Find all the matching pairs!',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 20),
      const GameSection(),
    ];
  }

  List<Widget> _buildFinished(BuildContext context) {
    return [
      const Text(
        'Congratulations! You found all pairs!',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 20),
      ElevatedButton(
        onPressed: () => context.read<BlockItemCubit>().resetGame(),
        child: const Text('Play Again'),
      ),
    ];
  }
}
