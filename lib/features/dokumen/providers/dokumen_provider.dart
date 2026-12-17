import 'package:flutter/material.dart';
import '../controllers/peraturan_controller.dart';

class DokumenProvider extends ChangeNotifier {
  final PeraturanController _controller;

  DokumenProvider(this._controller);

  List<String> jenisList = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadJenis() async {
    isLoading = true;
    notifyListeners();

    await _controller.loadData();

    if (_controller.errorMessage != null) {
      errorMessage = _controller.errorMessage;
      isLoading = false;
      notifyListeners();
      return;
    }

    final List<String> allJenis = _controller.listJenis.map((e) => e.namaJenis).toList();
    jenisList = allJenis;
    isLoading = false;

    notifyListeners();
  }

  void disposeController() {
    _controller.dispose();
  }
}