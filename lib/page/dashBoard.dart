import 'package:flutter/material.dart';
import 'home.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final TextEditingController _taskController = TextEditingController();
  final List<String> _tasks = [];
  final List<String> _notifications = [
    'Motion detected at Front Door',
    'Camera 2 is offline',
    'New AI task completed',
  ];

  void _handleMenuOption(String value) {
    switch (value) {
      case 'logout':
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
          (route) => false,
        );
        break;
      case 'settings':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Opening Settings...')),
        );
        break;
      case 'video_inputs':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Opening Video Inputs...')),
        );
        break;
    }
  }

  void _assignTask() {
    final task = _taskController.text.trim();
    if (task.isEmpty) return;
    setState(() {
      _tasks.insert(0, task);
      _taskController.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Task assigned to AI: "$task"')),
    );
  }

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF16213E),
        title: const Text('Dashboard', style: TextStyle(color: Colors.white)),
        automaticallyImplyLeading: false,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            color: const Color(0xFF16213E),
            onSelected: _handleMenuOption,
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'video_inputs',
                child: Row(
                  children: [
                    Icon(Icons.videocam, color: Colors.blueAccent),
                    SizedBox(width: 10),
                    Text('Video Inputs', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Icons.settings, color: Colors.grey),
                    SizedBox(width: 10),
                    Text('Settings', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.redAccent),
                    SizedBox(width: 10),
                    Text('Logout', style: TextStyle(color: Colors.redAccent)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── VIDEO SECTION ──────────────────────────────────────
            _sectionTitle('Video Feed', Icons.videocam),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blueAccent, width: 1.5),
              ),
              child: Stack(
                children: [
                  const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.videocam_off, color: Colors.grey, size: 48),
                        SizedBox(height: 8),
                        Text('No Camera Connected',
                            style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text('LIVE',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Camera thumbnails row
            Row(
              children: List.generate(
                3,
                (i) => Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: i < 2 ? 8 : 0),
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.blueAccent.withOpacity(0.4)),
                    ),
                    child: Center(
                      child: Text('Cam ${i + 1}',
                          style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ── NOTIFICATIONS SECTION ──────────────────────────────
            _sectionTitle('Notifications / Alerts', Icons.notifications_active),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF16213E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: _notifications.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('No new notifications',
                          style: TextStyle(color: Colors.grey)),
                    )
                  : Column(
                      children: _notifications.asMap().entries.map((entry) {
                        return ListTile(
                          leading: const Icon(Icons.warning_amber_rounded,
                              color: Colors.orangeAccent),
                          title: Text(entry.value,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 13)),
                          trailing: IconButton(
                            icon: const Icon(Icons.close,
                                color: Colors.grey, size: 18),
                            onPressed: () => setState(
                                () => _notifications.removeAt(entry.key)),
                          ),
                        );
                      }).toList(),
                    ),
            ),

            const SizedBox(height: 24),

            // ── AI TASK BAR ────────────────────────────────────────
            _sectionTitle('AI Agent Task Bar', Icons.smart_toy),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _taskController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Assign a task to AI agent...',
                      hintStyle: const TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: const Color(0xFF16213E),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon:
                          const Icon(Icons.edit, color: Colors.blueAccent),
                    ),
                    onSubmitted: (_) => _assignTask(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _assignTask,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding: const EdgeInsets.symmetric(
                        vertical: 16, horizontal: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Icon(Icons.send, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_tasks.isNotEmpty)
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF16213E),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: _tasks.asMap().entries.map((entry) {
                    return ListTile(
                      leading: const Icon(Icons.smart_toy,
                          color: Colors.blueAccent, size: 20),
                      title: Text(entry.value,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 13)),
                      trailing: const Icon(Icons.check_circle_outline,
                          color: Colors.greenAccent, size: 18),
                    );
                  }).toList(),
                ),
              ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.blueAccent, size: 20),
        const SizedBox(width: 8),
        Text(title,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold)),
      ],
    );
  }
}