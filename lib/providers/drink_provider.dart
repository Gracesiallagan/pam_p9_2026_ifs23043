import 'package:flutter/material.dart';
import '../data/models/drink_model.dart';
import '../data/services/drink_service.dart';

class DrinkProvider extends ChangeNotifier {
  List<Drink> drinks = [];
  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  bool isGenerating = false;
  String? errorMessage;

  Future<void> fetchDrinks() async {
    if (isLoading || !hasMore) return;

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await DrinkService.getDrinks(page);
      List data = result["data"];

      if (data.isEmpty) {
        hasMore = false;
      } else {
        drinks.addAll(data.map((e) => Drink.fromJson(e)).toList());
        page++;
      }
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> generate(String keyword, int total) async {
    isGenerating = true;
    errorMessage = null;
    notifyListeners();

    try {
      await DrinkService.generateDrinks(keyword, total);
      drinks.clear();
      page = 1;
      hasMore = true;
      await fetchDrinks();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isGenerating = false;
      notifyListeners();
    }
  }

  void reset() {
    drinks.clear();
    page = 1;
    hasMore = true;
    isLoading = false;
    isGenerating = false;
    errorMessage = null;
    notifyListeners();
  }
}
