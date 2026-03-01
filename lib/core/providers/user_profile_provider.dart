import 'package:flutter/foundation.dart';
import 'package:health_wallet_app/core/data/mock_data.dart';

class UserProfileProvider extends ChangeNotifier {
  UserProfile _profile = mockProfile;

  UserProfile get profile => _profile;

  void updateProfile(UserProfile newProfile) {
    _profile = newProfile;
    notifyListeners();
  }
}
