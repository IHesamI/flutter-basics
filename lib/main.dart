import 'package:flutter/material.dart';

/// 1. Entry Point & App Architecture
///
/// Every Flutter app starts with the main() function. It's the gateway to your application.
/// We call runApp() and pass it our root widget. This "attaches" the widget tree to the
/// screen and starts the Flutter engine.
void main() {
  runApp(const PersonalDashboardApp());
}

/// 2. StatelessWidget
///
/// We use a StatelessWidget for the 'App' because the overall configuration of the app
/// (like the title or theme) doesn't change while the app is running.
/// Stateless widgets are lightweight and "immutable" - if you need to change them,
/// you simply create a new instance with different parameters.
class PersonalDashboardApp extends StatelessWidget {
  const PersonalDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    /**
     * MaterialApp is a convenience widget that wraps several widgets that are
     * commonly required for Material Design applications. It sets up the
     * Navigator, provides Theming, and handles basic app-level configurations.
     */
    return MaterialApp(
      title: 'Personal Dashboard',
      debugShowCheckedModeBanner: false,

      /**
       * 5. Styling & Theming
       *
       * Instead of styling every single Text widget individually, we define a
       * ThemeData object here. This allows for a consistent look across the app
       * and makes it incredibly easy to switch to 'Dark Mode' later.
       */
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          primary: Colors.indigo,
          secondary: Colors.amber,
        ),
        // Customizing default text styles globally
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
          titleLarge: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    /**
     * Scaffold provides the high-level structure for a Material screen,
     * giving us slots for an AppBar, Body, FloatingActionButton, and more.
     */
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Dashboard'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: const SingleChildScrollView(
        /**
         * 3. Layout Widgets: Padding
         *
         * We wrap our content in Padding to ensure it doesn't touch the edges
         * of the screen. In Flutter, "Composition" is key – we wrap widgets
         * inside other widgets to add properties like padding or alignment.
         */
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WelcomeHeader(),
            SizedBox(height: 24),
            /**
             * 2. StatefulWidget: User Interaction
             *
             * This widget is stateful because it needs to remember and update
             * a 'counter' based on user taps.
             */
            GoalTracker(),
            SizedBox(height: 24),
            Text(
              'Recent Activities',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            /**
             * 4. List Views
             *
             * We use ActivityLog which contains our ListView.builder.
             */
            ActivityLog(),
          ],
        ),
      ),
    );
  }
}

/// A simple header component. Using a Column and Row to structure info.
class WelcomeHeader extends StatelessWidget {
  const WelcomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hello, Developer!',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const Text(
          'Here is what is happening today.',
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      ],
    );
  }
}

/// 2. StatefulWidget
///
/// Unlike StatelessWidget, a StatefulWidget can rebuild itself when its
/// internal data (State) changes. This is where 'interactivity' lives.
class GoalTracker extends StatefulWidget {
  const GoalTracker({super.key});

  @override
  State<GoalTracker> createState() => _GoalTrackerState();
}

class _GoalTrackerState extends State<GoalTracker> {
  int _completedTasks = 0;

  void _incrementTasks() {
    /**
     * setState() is the most important function in StatefulWidget.
     * It tells Flutter: "Hey, something changed! Please run the build()
     * method again so I can show the new data."
     */
    setState(() {
      _completedTasks++;
    });
  }

  @override
  Widget build(BuildContext context) {
    /**
     * 3. Layout Widgets: Container, Row, Column, Spacer
     */
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 30),
              const SizedBox(width: 12),
              const Text(
                'Daily Goal Progress',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              /**
               * Spacer() acts like a spring, pushing widgets away from
               * each other to fill the available space.
               */
              const Spacer(),
              Text(
                '$_completedTasks / 10',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // A simple progress bar
          LinearProgressIndicator(
            value: _completedTasks / 10,
            backgroundColor: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _incrementTasks,
            icon: const Icon(Icons.add),
            label: const Text('Complete a Task'),
          ),
        ],
      ),
    );
  }
}

/// 4. List Views: ListView.builder
///
/// When you have a list of unknown or large length, never use a basic Column.
/// ListView.builder is "lazy-loading" – it only builds the items that are
/// actually visible on the screen, which is critical for performance.
class ActivityLog extends StatelessWidget {
  const ActivityLog({super.key});

  // Mock data for our list
  final List<Map<String, String>> activities = const [
    {'title': 'Finished Flutter Tutorial', 'time': '2h ago', 'icon': 'check_circle'},
    {'title': 'Coffee Break', 'time': '4h ago', 'icon': 'coffee'},
    {'title': 'Code Review', 'time': 'Yesterday', 'icon': 'code'},
    {'title': 'Project Kickoff', 'time': '2 days ago', 'icon': 'rocket_launch'},
    {'title': 'Bug Fixing', 'time': '3 days ago', 'icon': 'bug_report'},
  ];

  @override
  Widget build(BuildContext context) {
    /**
     * Because we are inside a Column that is inside a SingleChildScrollView,
     * we must set 'shrinkWrap: true' and 'physics: NeverScrollableScrollPhysics()'
     * on our ListView. This prevents it from trying to scroll independently
     * and instead lets the outer SingleChildScrollView handle it.
     */
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: activities.length,
      itemBuilder: (context, index) {
        final item = activities[index];

        /**
         * ListTile is a pre-styled Material widget that's perfect for list items.
         */
        return Card(
          elevation: 0,
          color: Colors.grey[50],
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primary.withAlpha(25),
              child: Icon(
                _getIconData(item['icon']!),
                size: 20,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            title: Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.w500)),
            subtitle: Text(item['time']!),
            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
          ),
        );
      },
    );
  }

  // Helper to map our mock strings to actual Flutter Icons
  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'check_circle': return Icons.check_circle;
      case 'coffee': return Icons.coffee;
      case 'code': return Icons.code;
      case 'rocket_launch': return Icons.rocket_launch;
      case 'bug_report': return Icons.bug_report;
      default: return Icons.help_outline;
    }
  }
}
