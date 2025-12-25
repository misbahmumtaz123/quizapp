class SpacedRepetitionService {
  static int nextInterval(bool correct, int currentInterval) {
    if (!correct) return 1; // repeat soon
    return currentInterval * 2; // delay repetition
  }
}
