import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/flashcard.dart';
import '../../viewmodels/flashcard_viewmodel.dart';

class EditCardDialog extends StatefulWidget {
  final Flashcard? card;

  const EditCardDialog({super.key, this.card});

  @override
  State<EditCardDialog> createState() => _EditCardDialogState();
}

class _EditCardDialogState extends State<EditCardDialog> {
  late TextEditingController _questionController;
  late TextEditingController _answerController;

  @override
  void initState() {
    super.initState();
    _questionController = TextEditingController(text: widget.card?.question ?? '');
    _answerController = TextEditingController(text: widget.card?.answer ?? '');
  }

  @override
  void dispose() {
    _questionController.dispose();
    _answerController.dispose();
    super.dispose();
  }

  void _saveCard() {
    if (_questionController.text.trim().isEmpty || _answerController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter both question and answer')));
      return;
    }

    final viewModel = Provider.of<FlashcardViewModel>(context, listen: false);

    if (widget.card == null) {
      final newCard = Flashcard(
        id: DateTime.now().toString(),
        question: _questionController.text.trim(),
        answer: _answerController.text.trim(),
      );
      viewModel.addCard(newCard);
    } else {
      final updatedCard = widget.card!.copyWith(
        question: _questionController.text.trim(),
        answer: _answerController.text.trim(),
      );
      viewModel.updateCard(updatedCard);
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(widget.card == null ? 'Add Flashcard' : 'Edit Flashcard', style: const TextStyle(fontWeight: FontWeight.bold)),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _questionController,
              decoration: const InputDecoration(labelText: 'Question', border: OutlineInputBorder()),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _answerController,
              decoration: const InputDecoration(labelText: 'Answer', border: OutlineInputBorder()),
              maxLines: 3,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _saveCard,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
