import 'package:flutter/material.dart';
import '../models/trainer_model.dart';
import 'firestore_service.dart';
import 'auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

class GymState extends ChangeNotifier {
  FirestoreService? _firestoreService;
  AuthService? _authService;
  
  List<Trainer> _trainers = [];
  Trainer? _currentTrainer;
  String? _userRole;
  User? _currentUser;
  bool _isInitialized = false;
  bool _isAuthChecked = false; // NEW: track if we've checked the persistent login
  String? _initError;

  GymState() {
    Future.microtask(() => _checkFirebase());
  }

  Future<void> _checkFirebase() async {
    try {
      if (Firebase.apps.isEmpty) {
        _initError = "Firebase NOT initialized.";
        notifyListeners();
        return;
      }

      _firestoreService = FirestoreService();
      _authService = AuthService();
      _isInitialized = true;
      _init();
    } catch (e) {
      _isInitialized = false;
      _initError = "Setup error: ${e.toString()}";
      notifyListeners();
    }
  }

  void _init() {
    if (!_isInitialized) return;

    // Listen to Auth State Changes
    FirebaseAuth.instance.authStateChanges().listen((user) async {
      _currentUser = user;
      if (user != null) {
        _userRole = await _authService?.getUserRole(user.uid);
        _updateCurrentTrainer();
      } else {
        _userRole = null;
        _currentTrainer = null;
      }
      _isAuthChecked = true; // Auth check complete
      notifyListeners();
    });

    // Listen to Trainer Data Changes
    _firestoreService?.getTrainers().listen((trainersList) {
      _trainers = trainersList;
      _updateCurrentTrainer(); // Re-link whenever data updates
      notifyListeners();
    });

    // Ensure some trainers exist for development
    _firestoreService?.initializeTrainers();
  }

  void _updateCurrentTrainer() {
    if (_currentUser == null || _userRole != 'Trainer' || _trainers.isEmpty) return;

    try {
      // 1. Try to find trainer by UID (Secure Way)
      _currentTrainer = _trainers.firstWhere((t) => t.id == _currentUser!.uid);
    } catch (e) {
      // 2. Try to find trainer by Name fallback (Convenient Way for initial setup)
      try {
        String? nameToMatch = _currentUser!.displayName ?? _currentUser!.email?.split('@')[0];
        if (nameToMatch != null) {
          _currentTrainer = _trainers.firstWhere((t) => t.name.toLowerCase() == nameToMatch.toLowerCase());
        }
      } catch (e) {
        // Still not found
      }
    }
  }

  List<Trainer> get trainers => _trainers;
  Trainer? get currentTrainer => _currentTrainer;
  String? get userRole => _userRole;
  User? get currentUser => _currentUser;
  bool get isInitialized => _isInitialized;
  bool get isAuthChecked => _isAuthChecked; // NEW
  String? get initError => _initError;

  Future<bool> loginWithEmail(String email, String password) async {
    if (!_isInitialized || _authService == null) return false;
    
    final result = await _authService!.signIn(email, password);
    if (result != null) {
      _userRole = await _authService!.getUserRole(result.user!.uid);
      _updateCurrentTrainer();
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() async {
    if (_authService != null) await _authService!.signOut();
    _currentTrainer = null;
    _userRole = null;
    notifyListeners();
  }

  void selectTrainer(String id) {
    _currentTrainer = _trainers.firstWhere((t) => t.id == id);
    notifyListeners();
  }

  Future<void> addEntry(String trainerId, double received, double fine, double reg, double pt) async {
    if (!_isInitialized || _firestoreService == null) return;

    final newEntry = TrainerEntry(
      id: '', 
      date: DateTime.now(),
      fees: received,
      fineAmount: fine,
      registrationAmount: reg,
      ptAmount: pt,
    );
    
    await _firestoreService!.addEntry(trainerId, newEntry);
  }

  double get monthlyIncome => monthlyFeesIncome + monthlyFineIncome + monthlyRegIncome + monthlyPTIncome;

  double get monthlyFeesIncome {
    double total = 0;
    final now = DateTime.now();
    for (var trainer in _trainers) {
      for (var entry in trainer.entries) {
        if (entry.date.month == now.month && entry.date.year == now.year) {
          total += entry.fees;
        }
      }
    }
    return total;
  }

  double get monthlyFineIncome {
    double total = 0;
    final now = DateTime.now();
    for (var trainer in _trainers) {
      for (var entry in trainer.entries) {
        if (entry.date.month == now.month && entry.date.year == now.year) {
          total += entry.fineAmount;
        }
      }
    }
    return total;
  }

  double get monthlyRegIncome {
    double total = 0;
    final now = DateTime.now();
    for (var trainer in _trainers) {
      for (var entry in trainer.entries) {
        if (entry.date.month == now.month && entry.date.year == now.year) {
          total += entry.registrationAmount;
        }
      }
    }
    return total;
  }

  double get monthlyPTIncome {
    double total = 0;
    final now = DateTime.now();
    for (var trainer in _trainers) {
      for (var entry in trainer.entries) {
        if (entry.date.month == now.month && entry.date.year == now.year) {
          total += entry.ptAmount;
        }
      }
    }
    return total;
  }

  Map<int, double> getDailyTotalIncome() {
    Map<int, double> daily = {};
    final now = DateTime.now();
    for (var trainer in _trainers) {
      for (var entry in trainer.entries) {
        if (entry.date.month == now.month && entry.date.year == now.year) {
          daily[entry.date.day] = (daily[entry.date.day] ?? 0) + entry.total;
        }
      }
    }
    return daily;
  }
}
