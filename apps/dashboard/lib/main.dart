import 'package:cryo_core/cryo_core.dart';
import 'package:cryo_design/cryo_design.dart';
import 'package:material_ui/material_ui.dart';

import 'storage/open_store.dart';
import 'storage/task_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DashboardStore? store;
  try {
    store = await openDashboardStore();
    final initial = restoreBoard(await store.load());
    runApp(CryoApp(store: store, initial: initial));
  } catch (_) {
    store?.close();
    runApp(MaterialApp(
      theme: CryoTheme.dark(),
      home: const Scaffold(body: Center(
        child: Text('Persistent storage unavailable. Restart after checking storage permissions.'),
      )),
    ));
  }
}

class CryoApp extends StatefulWidget {
  const CryoApp({super.key, this.store, this.initial});
  final DashboardStore? store;
  final TaskBoard? initial;
  @override
  State<CryoApp> createState() => _CryoAppState();
}

class _CryoAppState extends State<CryoApp> {
  late final TaskBoard board = widget.initial ?? sampleBoard();
  bool dark = true;
  bool saving = false;
  String? storageError;
  bool _disposed = false;

  Future<void> _toggle(LabTask task) async {
    if (saving) return;
    final store = widget.store;
    if (store == null) {
      setState(() => board.toggle(task.id));
      return;
    }
    setState(() { saving = true; storageError = null; });
    try {
      await store.put(task.toggle());
      if (mounted) setState(() => board.toggle(task.id));
    } catch (_) {
      if (mounted) setState(() => storageError = 'Save failed; task unchanged. Retry.');
    } finally {
      if (_disposed) {
        store.close();
      } else if (mounted) {
        setState(() => saving = false);
      }
    }
  }

  @override
  void dispose() {
    _disposed = true;
    if (!saving) widget.store?.close();
    super.dispose();
  }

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
                  onChanged: saving ? null : (_) => _toggle(task),
                )),
                const SizedBox(height: 12),
                Text(widget.store == null ? 'In-memory test mode' : 'Local storage: ${widget.store!.label}'),
                if (saving) const Text('Saving…'),
                if (storageError != null) Text(storageError!),
                const Text('Local only · no network or credentials required'),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
