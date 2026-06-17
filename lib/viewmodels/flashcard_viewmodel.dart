import 'package:flutter/material.dart';
import '../models/flashcard.dart';

class FlashcardViewModel extends ChangeNotifier {
  final List<Flashcard> _cards = [
    Flashcard(id: '1', question: 'What is Flutter?', answer: 'Flutter is an open-source UI software development kit created by Google.'),
    Flashcard(id: '2', question: 'What is Dart?', answer: 'Dart is a client-optimized programming language for apps on multiple platforms.'),
  ];
  
  int _currentIndex = 0;
  bool _isFlipped = false;

  List<Flashcard> get cards => _cards;
  int get currentIndex => _currentIndex;
  bool get isFlipped => _isFlipped;

  Flashcard? get currentCard {
    if (_cards.isEmpty) return null;
    return _cards[_currentIndex];
  }

  void addCard(Flashcard card) {
    _cards.add(card);
    if (_cards.length == 1) {
      _currentIndex = 0;
    }
    notifyListeners();
  }

  void updateCard(Flashcard updatedCard) {
    int index = _cards.indexWhere((c) => c.id == updatedCard.id);
    if (index != -1) {
      _cards[index] = updatedCard;
      notifyListeners();
    }
  }

  void deleteCard(String id) {
    _cards.removeWhere((c) => c.id == id);
    if (_currentIndex >= _cards.length && _cards.isNotEmpty) {
      _currentIndex = _cards.length - 1;
    } else if (_cards.isEmpty) {
      _currentIndex = 0;
    }
    _isFlipped = false;
    notifyListeners();
  }

  void nextCard() {
    if (_cards.isNotEmpty && _currentIndex < _cards.length - 1) {
      _currentIndex++;
      _isFlipped = false;
      notifyListeners();
    }
  }

  void previousCard() {
    if (_currentIndex > 0) {
      _currentIndex--;
      _isFlipped = false;
      notifyListeners();
    }
  }

  void flipCard() {
    _isFlipped = !_isFlipped;
    notifyListeners();
  }
}
