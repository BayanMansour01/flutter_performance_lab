import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class JankExampleScreen extends StatefulWidget {
  const JankExampleScreen({super.key});

  @override
  State<JankExampleScreen> createState() => _JankExampleScreenState();
}

class _JankExampleScreenState extends State<JankExampleScreen> {
  String _status = 'Ready';

  bool get _isProcessing => _status.startsWith('Processing');

  void _runHeavyTaskOnMainThread() {
    setState(() => _status = 'Processing on Main Thread (Freezing)...');

    int result = 0;
    for (int i = 0; i < 900000000; i++) {
      result += i;
    }

    setState(() => _status = 'Task Done! Result: $result');
  }

  void _runHeavyTaskWithIsolate() async {
    setState(() => _status = 'Processing on Isolate (Smooth)...');

    final int result = await compute(_heavyCalculation, 900000000);

    setState(() => _status = 'Task Done! Result: $result');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lesson 1 - Jank vs Smooth (Isolate)'),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFF4E6), Color(0xFFFFFFFF)],
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 26,
                        height: 26,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          color: _isProcessing
                              ? theme.colorScheme.primary
                              : Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'UI Workload Monitor',
                        style: theme.textTheme.titleMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Card(
                    elevation: 0,
                    color: Colors.white.withValues(alpha: 0.92),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Text(
                        _status,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      backgroundColor: const Color(0xFFB42318),
                    ),
                    onPressed: _runHeavyTaskOnMainThread,
                    icon: const Icon(Icons.warning_amber_rounded),
                    label: const Text('Run Task on UI Thread (Causes Jank)'),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      backgroundColor: const Color(0xFF027A48),
                    ),
                    onPressed: _runHeavyTaskWithIsolate,
                    icon: const Icon(Icons.bolt_outlined),
                    label: const Text('Run Task with Isolate (Smooth 60 FPS)'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

int _heavyCalculation(int max) {
  int result = 0;
  for (int i = 0; i < max; i++) {
    result += i;
  }
  return result;
}
