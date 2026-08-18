import 'dart:math';
import '../models/ride_model.dart';
import 'ride_service.dart';

/// Fully local, rule-based mock "AI" assistant.
/// No external API calls — simulates intelligent responses using
/// pattern matching + dummy ride data analysis.
class AIAssistantService {
  static final List<RideModel> _history = RideService.rideHistory();

  static Future<String> generateResponse(String userInput) async {
    // simulate network/thinking delay for realism
    await Future.delayed(Duration(milliseconds: 600 + Random().nextInt(500)));

    final input = userInput.toLowerCase().trim();

    if (_matches(input, ['which ride', 'what ride', 'recommend a ride', 'suggest a ride'])) {
      return _recommendRide();
    }
    if (_matches(input, ['how much did i spend', 'total spend', 'total spent', 'how much have i spent'])) {
      return _totalSpend();
    }
    // NOTE: specific checks (most expensive / cheapest) must come BEFORE
    // the generic 'expensive' check below, otherwise they'd get caught by it.
    if (_matches(input, ['most expensive', 'priciest', 'costliest ride', 'expensivest'])) {
      return _mostExpensiveRide();
    }
    if (_matches(input, ['cheapest', 'least expensive', 'most affordable', 'lowest fare'])) {
      return _cheapestRide();
    }
    if (_matches(input, ['longest ride', 'farthest ride', 'longest trip'])) {
      return _longestRide();
    }
    if (_matches(input, ['cancelled ride', 'cancel rate', 'how many rides cancelled', 'cancellations'])) {
      return _cancelledRides();
    }
    if (_matches(input, ['compare ride type', 'compare rides', 'which ride type', 'ride type breakdown'])) {
      return _compareRideTypes();
    }
    if (_matches(input, ['expensive', 'why was my last ride', 'costly'])) {
      return _explainExpensiveRide();
    }
    if (_matches(input, ['frequent destination', 'most visited', 'top destination', 'where do i go'])) {
      return _frequentDestinations();
    }
    if (_matches(input, ['analyze', 'analysis', 'insight', 'summary of my rides'])) {
      return _analyzeRides();
    }
    if (_matches(input, ['hello', 'hi', 'hey'])) {
      return "Hey there! 👋 I'm your RideAI assistant. Ask me things like *\"Which ride should I choose?\"* or *\"Analyze my rides\"* and I'll help you out.";
    }
    if (_matches(input, ['thank', 'thanks'])) {
      return "You're welcome! 🚗 Safe travels.";
    }

    return _fallback();
  }

  static bool _matches(String input, List<String> keywords) {
    return keywords.any((k) => input.contains(k));
  }

  static String _recommendRide() {
    final completed = _history.where((r) => r.status == RideStatus.completed).toList();
    if (completed.isEmpty) {
      return "You don't have ride history yet, so I'd suggest starting with **RideGo** — affordable and reliable for everyday trips.";
    }
    final avgFare = completed.map((r) => r.fare).reduce((a, b) => a + b) / completed.length;

    if (avgFare < 150) {
      return "Based on your past trips, you usually prefer budget-friendly rides. I'd recommend **RideGo** or **RideBike** for your next trip — quick and light on the wallet. 💰";
    } else if (avgFare < 400) {
      return "Looking at your ride patterns, **RideGo** offers the best balance of comfort and price for you right now. If you're commuting during peak hours, consider **RidePremium** for reliability. 🚘";
    } else {
      return "You tend to book longer or premium trips. **RidePremium** or **RideXL** would suit you best for comfort on longer distances. ✨";
    }
  }

  static String _totalSpend() {
    final completed = _history.where((r) => r.status == RideStatus.completed).toList();
    final total = completed.fold<double>(0, (sum, r) => sum + r.fare);
    final count = completed.length;
    return "You've spent a total of **₹${total.toStringAsFixed(0)}** across **$count completed rides**. That's an average of **₹${(total / (count == 0 ? 1 : count)).toStringAsFixed(0)}** per ride. 📊";
  }

  static String _explainExpensiveRide() {
    final completed = _history.where((r) => r.status == RideStatus.completed).toList();
    if (completed.isEmpty) return "You don't have any completed rides yet to analyze.";
    completed.sort((a, b) => b.fare.compareTo(a.fare));
    final mostExpensive = completed.first;
    return "Your priciest recent ride was **${mostExpensive.rideType}** from ${mostExpensive.pickup} to ${mostExpensive.destination}, costing **₹${mostExpensive.fare.toStringAsFixed(0)}**.\n\nThis was mainly due to the longer distance of **${mostExpensive.distanceKm.toStringAsFixed(1)} km** and the premium ride category. Choosing **RideGo** on similar routes could save you around 30-35%. 💡";
  }

  /// Directly answers "which ride was my most expensive ride" style questions.
  static String _mostExpensiveRide() {
    final completed = _history.where((r) => r.status == RideStatus.completed).toList();
    if (completed.isEmpty) return "You don't have any completed rides yet to compare.";
    completed.sort((a, b) => b.fare.compareTo(a.fare));
    final ride = completed.first;
    return "Your most expensive ride was a **${ride.rideType}** from **${ride.pickup}** to **${ride.destination}** — it cost **₹${ride.fare.toStringAsFixed(0)}** for **${ride.distanceKm.toStringAsFixed(1)} km** (${ride.durationMinutes} mins). 🚕💸";
  }

  /// Answers "cheapest / most affordable ride" style questions.
  static String _cheapestRide() {
    final completed = _history.where((r) => r.status == RideStatus.completed).toList();
    if (completed.isEmpty) return "You don't have any completed rides yet to compare.";
    completed.sort((a, b) => a.fare.compareTo(b.fare));
    final ride = completed.first;
    return "Your cheapest ride was a **${ride.rideType}** from **${ride.pickup}** to **${ride.destination}**, costing just **₹${ride.fare.toStringAsFixed(0)}** for **${ride.distanceKm.toStringAsFixed(1)} km**. Nice and budget-friendly! 💰";
  }

  /// Answers "longest ride / farthest ride" style questions.
  static String _longestRide() {
    final completed = _history.where((r) => r.status == RideStatus.completed).toList();
    if (completed.isEmpty) return "You don't have any completed rides yet to compare.";
    completed.sort((a, b) => b.distanceKm.compareTo(a.distanceKm));
    final ride = completed.first;
    return "Your longest ride was from **${ride.pickup}** to **${ride.destination}** — **${ride.distanceKm.toStringAsFixed(1)} km** and took about **${ride.durationMinutes} mins**, costing ₹${ride.fare.toStringAsFixed(0)}. 🛣️";
  }

  /// Answers questions about cancelled rides.
  static String _cancelledRides() {
    final cancelled = _history.where((r) => r.status == RideStatus.cancelled).toList();
    final total = _history.length;
    if (total == 0) return "You don't have any ride history yet.";
    final rate = (cancelled.length / total * 100);
    return "You've had **${cancelled.length} cancelled ride${cancelled.length == 1 ? '' : 's'}** out of $total total — that's about **${rate.toStringAsFixed(0)}%** of your bookings. ${cancelled.isEmpty ? "Great track record! ✅" : "Not bad, but worth keeping an eye on. 🔍"}";
  }

  /// Breaks down average fare per ride type so users can compare options.
  static String _compareRideTypes() {
    final completed = _history.where((r) => r.status == RideStatus.completed).toList();
    if (completed.isEmpty) return "You don't have any completed rides yet to compare.";

    final Map<String, List<double>> fareByType = {};
    for (final r in completed) {
      fareByType.putIfAbsent(r.rideType, () => []).add(r.fare);
    }

    final lines = fareByType.entries.map((e) {
      final avg = e.value.reduce((a, b) => a + b) / e.value.length;
      return "• ${e.key}: avg ₹${avg.toStringAsFixed(0)} (${e.value.length} ride${e.value.length == 1 ? '' : 's'})";
    }).join('\n');

    return "Here's how your ride types compare 🔍\n\n$lines\n\nPick based on how much you value comfort vs. cost for each trip!";
  }

  static String _frequentDestinations() {
    final Map<String, int> freq = {};
    for (final r in _history) {
      freq[r.destination] = (freq[r.destination] ?? 0) + 1;
    }
    final sorted = freq.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final top = sorted.take(3).toList();
    if (top.isEmpty) return "You don't have enough ride data yet for this insight.";
    final lines = top.map((e) => "• ${e.key} — ${e.value} trip${e.value > 1 ? 's' : ''}").join('\n');
    return "Here are your most frequent destinations:\n\n$lines\n\nLooks like you travel these routes often — I can help you save a shortcut next time! 📍";
  }

  static String _analyzeRides() {
    final completed = _history.where((r) => r.status == RideStatus.completed).toList();
    if (completed.isEmpty) return "No completed rides available to analyze yet.";
    final totalDistance = completed.fold<double>(0, (sum, r) => sum + r.distanceKm);
    final totalFare = completed.fold<double>(0, (sum, r) => sum + r.fare);
    final avgDuration = completed.fold<int>(0, (sum, r) => sum + r.durationMinutes) / completed.length;

    final Map<String, int> rideTypeFreq = {};
    for (final r in completed) {
      rideTypeFreq[r.rideType] = (rideTypeFreq[r.rideType] ?? 0) + 1;
    }
    final favType = rideTypeFreq.entries.reduce((a, b) => a.value > b.value ? a : b).key;

    return "Here's your ride analysis 📈\n\n"
        "• Total rides: ${completed.length}\n"
        "• Total distance: ${totalDistance.toStringAsFixed(1)} km\n"
        "• Total spend: ₹${totalFare.toStringAsFixed(0)}\n"
        "• Avg. ride duration: ${avgDuration.toStringAsFixed(0)} mins\n"
        "• Most used ride type: $favType\n\n"
        "You're a fairly consistent rider! Sticking with $favType seems to work well for your routine trips. 🚀";
  }

  static String _fallback() {
    const responses = [
      "I'm still learning that one 🤔 — try asking about your spending, ride recommendations, or ride history.",
      "Hmm, I couldn't quite catch that. You can ask me things like *\"Analyze my rides\"* or *\"Show my frequent destinations\"*.",
      "I'm best at ride insights right now! Try: *\"Which ride should I choose?\"* or *\"How much did I spend?\"*",
    ];
    return responses[Random().nextInt(responses.length)];
  }
}