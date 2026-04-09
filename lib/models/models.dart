import 'package:flutter/material.dart';

enum PackageType { taehyung, foo }

class StudyPackage {
  final String id;
  final String authorName;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final PackageType type;
  final List<Episode> episodes;

  const StudyPackage({
    required this.id,
    required this.authorName,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.type,
    required this.episodes,
  });
}

class Episode {
  final int number;
  final String title;
  final String subtitle;
  final bool locked;

  const Episode({
    required this.number,
    required this.title,
    required this.subtitle,
    required this.locked,
  });
}

/// A single step in an episode timeline.
/// Either a chat message (text), or a quiz block.
abstract class StoryStep {
  const StoryStep();
}

class MessageStep extends StoryStep {
  final String text;
  final bool isMe; // false = other person sending
  const MessageStep(this.text, {this.isMe = false});
}

class QuizStep extends StoryStep {
  final String question;
  final List<String> options;
  final int correctIndex;
  const QuizStep({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}
