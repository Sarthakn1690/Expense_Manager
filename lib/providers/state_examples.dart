import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// --- InheritedWidget Example ---
class AppThemeData {
  final Color primaryColor;
  AppThemeData({required this.primaryColor});
}

class ThemeInheritedWidget extends InheritedWidget {
  final AppThemeData data;

  const ThemeInheritedWidget({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  static ThemeInheritedWidget? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ThemeInheritedWidget>();
  }

  @override
  bool updateShouldNotify(ThemeInheritedWidget oldWidget) {
    return data != oldWidget.data;
  }
}

// --- Riverpod Example ---
// Sticking to a simple StateProvider as requested
final counterProvider = StateProvider<int>((ref) => 0);

class RiverpodExample extends ConsumerWidget {
  const RiverpodExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Riverpod StateProvider Example:', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Count: $count', style: const TextStyle(fontSize: 20)),
            ElevatedButton(
              onPressed: () => ref.read(counterProvider.notifier).state++,
              child: const Text('Increment Riverpod Counter'),
            ),
          ],
        ),
      ),
    );
  }
}

// InheritedWidget usage example widget
class InheritedWidgetExample extends StatelessWidget {
  const InheritedWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    final themeData = ThemeInheritedWidget.of(context)?.data;
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('InheritedWidget Example:', style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Primary Color from InheritedWidget: '),
                Container(
                  width: 20,
                  height: 20,
                  color: themeData?.primaryColor ?? Colors.grey,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
