import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../data/repositories/game_repository.dart';

final gameRepositoryProvider = Provider<GameRepository>((ref) {
  return GameRepository();
});
