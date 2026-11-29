import 'player_assignment.dart';
import 'word_entry.dart';

enum GameStatus { playing, innocentTeamWon, impostersWon }

enum WinCondition { dynamicThreshold, fixedTwoWrongVotes }

class GameState {
  GameState({
    required List<PlayerAssignment> allAssignments,
    required List<PlayerAssignment> activeAssignments,
    required List<PlayerAssignment> eliminatedAssignments,
    required this.wrongVotes,
    required this.roundsCompleted,
    required this.status,
    this.difficulty = WordDifficulty.medium,
    this.newWordEveryRound = false,
    this.impostersKnowEachOther = false,
    this.winCondition = WinCondition.dynamicThreshold,
    this.showHints = true,
  }) : allAssignments = List.unmodifiable(allAssignments),
       activeAssignments = List.unmodifiable(activeAssignments),
       eliminatedAssignments = List.unmodifiable(eliminatedAssignments);

  factory GameState.initial(
    List<PlayerAssignment> assignments, {
    WordDifficulty difficulty = WordDifficulty.medium,
    bool newWordEveryRound = false,
    bool impostersKnowEachOther = false,
    WinCondition winCondition = WinCondition.dynamicThreshold,
    bool showHints = true,
  }) {
    return GameState(
      allAssignments: assignments,
      activeAssignments: assignments,
      eliminatedAssignments: const [],
      wrongVotes: 0,
      roundsCompleted: 0,
      status: GameStatus.playing,
      difficulty: difficulty,
      newWordEveryRound: newWordEveryRound,
      impostersKnowEachOther: impostersKnowEachOther,
      winCondition: winCondition,
      showHints: showHints,
    );
  }

  final List<PlayerAssignment> allAssignments;
  final List<PlayerAssignment> activeAssignments;
  final List<PlayerAssignment> eliminatedAssignments;

  final int wrongVotes;
  final int roundsCompleted;
  final GameStatus status;
  final WordDifficulty difficulty;
  final bool newWordEveryRound;
  final bool impostersKnowEachOther;
  final WinCondition winCondition;
  final bool showHints;
  int get remainingImposters {
    return activeAssignments.where((player) => player.isImposter).length;
  }

  int get currentRound => roundsCompleted + 1;

  bool get isFinished => status != GameStatus.playing;
}
