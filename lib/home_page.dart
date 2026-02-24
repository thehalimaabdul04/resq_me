import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 249, 250),
      bottomNavigationBar: _bottomNav(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 12),

                /// HEADER
                _header(),

                const SizedBox(height: 12),

                /// SOS BUTTON
                _sosButton(width),

                const SizedBox(height: 12),

                const Text(
                  'Hold for 3 seconds to request help\nRelease to cancel',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 24),

                /// AI CARD
                _aiCard(),

                const SizedBox(height: 24),

                /// QUICK ACTIONS
                _quickActions(),

                const SizedBox(height: 24),

                /// SAFETY TIP
                _safetyTip(),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ---------------- HEADER ----------------
  Widget _header() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 22,
          backgroundImage: AssetImage('assets/images/avatar.png'), // optional
        ),
        const SizedBox(width: 10),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Evening, Ifeoluwa',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            Text(
              'Stay Safe',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const Spacer(),
        CircleAvatar(
          backgroundColor:Color.fromARGB(255, 24, 43, 150),
          child: const Icon(Icons.notifications, color: Colors.white),
        ),
      ],
    );
  }

  /// ---------------- SOS BUTTON ----------------
  Widget _sosButton(double width) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: width * 0.4,
          height: width * 0.4,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.red.withOpacity(0.04),
          ),
        ),
        Container(
          width: width * 0.25,
          height: width * 0.25,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.red,
          ),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.star, color: Colors.white, size: 36),
              SizedBox(height: 8),
              Text(
                'SOS',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// ---------------- AI CARD ----------------
  Widget _aiCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Not sure? Chat with AI',
            style: TextStyle(fontWeight: FontWeight.bold, color: Color.fromARGB(255, 24, 43, 150)),
          ),
          SizedBox(height: 6),
           Text(
            'Describe what happened. I\'ll assess and help you.',
            style: TextStyle(color: Color.fromARGB(255, 24, 43, 150)),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.chat),
                  label: const Text('Start Chat'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.mic),
                  label: const Text('Voice Help'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 24, 43, 150),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ---------------- QUICK ACTIONS ----------------
  Widget _quickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(fontWeight: FontWeight.bold, color: Color.fromARGB(255, 24, 43, 150)),
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
           childAspectRatio: 1.6,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: const [
            _QuickCard(icon: Icons.report_outlined, label: 'Report for someone'),
            _QuickCard(icon: Icons.medical_services, label: 'First aid guide'),
            _QuickCard(icon: Icons.contacts_outlined, label: 'Emergency contacts'),
            _QuickCard(icon: Icons.person, label: 'Medical profile'),
          ],
        ),
      ],
    );
  }

  /// ---------------- SAFETY TIP ----------------
  Widget _safetyTip() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Row(
        children: [
          Icon(Icons.info, color:Color.fromARGB(255, 24, 43, 150)),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'SAFETY TIP OF THE DAY\nKeep a basic first aid kit in your vehicle at all times. Check the expiration dates every six months.',
              style: TextStyle(fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  /// ---------------- BOTTOM NAV ----------------
  Widget _bottomNav() {
    return BottomNavigationBar(
      currentIndex: 0,
      selectedItemColor:Color.fromARGB(255, 24, 43, 150),
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.warning),
          label: 'SOS',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.history),
          label: 'History',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings),
          label: 'Settings',
        ),
      ],
    );
  }
}

/// ---------------- QUICK ACTION CARD ----------------
class _QuickCard extends StatelessWidget {
  final IconData icon;
  final String label;

  const _QuickCard({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.symmetric(vertical: 26, horizontal: 26),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Color.fromARGB(255, 24, 43, 150), size: 22),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}