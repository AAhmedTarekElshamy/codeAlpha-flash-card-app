import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/flashcard_viewmodel.dart';
import 'widgets/flashcard_widget.dart';
import 'card_manager_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Flashcards', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt, color: Colors.deepPurple),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CardManagerScreen()),
              );
            },
          )
        ],
      ),
      body: Consumer<FlashcardViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.cards.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.style, size: 80, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text(
                    'No flashcards available.\nAdd some to start studying!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CardManagerScreen()),
                      );
                    },
                    child: const Text('Manage Cards'),
                  )
                ],
              ),
            );
          }

          final card = viewModel.currentCard!;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Card ${viewModel.currentIndex + 1} of ${viewModel.cards.length}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black54),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: Center(
                    child: FlashcardWidget(
                      card: card,
                      isFlipped: viewModel.isFlipped,
                      onFlip: () => viewModel.flipCard(),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: viewModel.currentIndex > 0 ? () => viewModel.previousCard() : null,
                      icon: const Icon(Icons.arrow_back_ios_rounded, size: 28),
                      color: Colors.deepPurple,
                      disabledColor: Colors.grey.shade300,
                    ),
                    ElevatedButton(
                      onPressed: () => viewModel.flipCard(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        elevation: 5,
                      ),
                      child: Text(
                        viewModel.isFlipped ? 'Show Question' : 'Show Answer',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                    IconButton(
                      onPressed: viewModel.currentIndex < viewModel.cards.length - 1 ? () => viewModel.nextCard() : null,
                      icon: const Icon(Icons.arrow_forward_ios_rounded, size: 28),
                      color: Colors.deepPurple,
                      disabledColor: Colors.grey.shade300,
                    ),
                  ],
                ),
                const SizedBox(height: 30),
              ],
            ),
          );
        },
      ),
    );
  }
}
