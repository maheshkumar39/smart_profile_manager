import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_profile_manager/models/profile.dart';

class ProfileProvider with ChangeNotifier {
  Profile? _profile;
  bool _isLoading = false;
  String? _errorMessage;

  Profile? get profile => _profile;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadProfile() async {
    _setLoading(true);
    try {
      final prefs = await SharedPreferences.getInstance();
      _profile = Profile.fromMap({
        'fullName': prefs.getString('fullName'),
        'email': prefs.getString('email'),
        'phoneNumber': prefs.getString('phoneNumber'),
        'profileImagePath': prefs.getString('profileImagePath'),
      });
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Failed to load profile. Please try again.';
    } finally {
      _setLoading(false);
    }
  }

  Future<void> saveProfile(Profile newProfile) async {
    _setLoading(true);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('fullName', newProfile.fullName ?? '');
      await prefs.setString('email', newProfile.email ?? '');
      await prefs.setString('phoneNumber', newProfile.phoneNumber ?? '');
      if (newProfile.profileImagePath != null) {
        await prefs.setString('profileImagePath', newProfile.profileImagePath!);
      } else {
        await prefs.remove('profileImagePath');
      }
      _profile = newProfile.copyWith();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Failed to save profile. Please try again.';
    } finally {
      _setLoading(false);
    }
  }

  Future<void> resetProfile(BuildContext context) async {
    bool? confirm = await _showResetDialog(context);
    if (confirm == true) {
      _setLoading(true);
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.clear();
        _profile = null;
        _errorMessage = null;
      } catch (e) {
        _errorMessage = 'Failed to reset profile. Please try again.';
      } finally {
        _setLoading(false);
      }
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<bool?> _showResetDialog(BuildContext context) async {
    return showDialog<bool>(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Theme.of(context).cardTheme.color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Reset Profile',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              Text(
                'Are you sure you want to reset your profile? This action cannot be undone.',
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text(
                      'Cancel',
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: Text(
                      'Reset',
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
