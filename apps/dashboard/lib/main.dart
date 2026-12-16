import 'package:cryo_core/cryo_core.dart';
import 'package:cryo_design/cryo_design.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const CryoApp());

class CryoApp extends StatefulWidget {
  const CryoApp({super.key});
  @override
  State<CryoApp> createState() => _CryoAppState();
}

class _CryoAppState extends State<CryoApp> {
  final TaskBoard board = sampleBoard();
  bool dark = true;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'CryoPG Lab',
    theme: CryoTheme.light(),
    darkTheme: CryoTheme.dark(),
    themeMode: dark ? ThemeMode.dark : ThemeMode.light,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('CRYOPG / ENGINEERING LAB'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            onPressed: () => setState(() => dark = !dark),
            icon: const Icon(Icons.brightness_6),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: ListView(
              padding: const EdgeInsets.all(CryoTheme.spacing),
              children: [
                Text('Engineering cockpit',
                  style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(CryoTheme.spacing),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${board.completed} / ${board.tasks.length} complete'),
                        const SizedBox(height: 12),
                        TweenAnimationBuilder<double>(
                          tween: Tween(end: board.progress),
                          duration: MediaQuery.of(context).disableAnimations
                              ? Duration.zero : const Duration(milliseconds: 220),
                          builder: (context, value, child) =>
                              LinearProgressIndicator(
                                value: value,
                                semanticsLabel: 'Task completion',
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
                ...board.tasks.map((task) => CheckboxListTile(
                  key: ValueKey(task.id),
                  title: Text(task.title),
                  value: task.done,
                  onChanged: (_) => setState(() => board.toggle(task.id)),
                )),
                const SizedBox(height: 12),
                const Text('Local demo · no network or credentials required'),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
