
class DebugSwitch {
  bool failNextLoad = false;
  bool failNextSave = false;

  bool takeLoadFailure() {
    final v = failNextLoad;
    failNextLoad = false;
    return v;
  }

  bool takeSaveFailure() {
    final v = failNextSave;
    failNextSave = false;
    return v;
  }
}
