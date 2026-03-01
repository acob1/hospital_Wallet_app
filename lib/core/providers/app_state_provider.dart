import 'package:flutter/foundation.dart';

class AppStateProvider extends ChangeNotifier {
  bool _isPatientMode = true;
  String _language = 'en';

  bool get isPatientMode => _isPatientMode;
  String get language => _language;

  void toggleMode() {
    _isPatientMode = !_isPatientMode;
    notifyListeners();
  }

  void setPatientMode(bool value) {
    if (_isPatientMode != value) {
      _isPatientMode = value;
      notifyListeners();
    }
  }

  void setLanguage(String lang) {
    if (_language != lang) {
      _language = lang;
      notifyListeners();
    }
  }
}
