import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Map<int, List<Map<String, String>>> dutyRoster = {
  1: [
    {'name': 'Taiye Otaru', 'phone': '09018232506', 'image': 'images/Taye.PNG'},
    {'name': 'Godwin Ikeyi', 'phone': '07054477294', 'image': 'images/Godwin.PNG'}
  ],
  2: [
    {'name': 'Peter Osadolor', 'phone': '07012024213', 'image': 'images/Peter.PNG'}
  ],
  3: [
    {'name': 'John Igoche', 'phone': '08108714001', 'image': 'images/John.PNG'}
  ],
  4: [
    {'name': 'Harrison Onigba', 'phone': '09076505820', 'image': 'images/Harrison.PNG'}
  ],
  5: [
    {'name': 'Chioma Lazarus', 'phone': '09115903477', 'image': 'images/chylaz.PNG'},
    {'name': 'Jonah Daniel', 'phone': ' 09122864143', 'image': 'images/Jonah.PNG'}
  ],
  6: [
    {'name': 'Chibuikem Nwaogu', 'phone': '09124573337', 'image': 'images/Rex.PNG'},
    {'name': 'Ever Anubi', 'phone': '09077230193', 'image': 'images/Ever.PNG'}
  ],
  7: [
    {'name': 'Kingsley Leo', 'phone': '08129426608', 'image': 'images/Leo.PNG'},
    {'name': 'Oshoma Abubakar', 'phone': '09015380166', 'image': 'images/Oshoma.PNG'}
  ],
  8: [
    {'name': 'Kehinde Oluwatayo', 'phone': '09112983969', 'image': 'images/Kehinde.PNG'}
  ],
  9: [
    {'name': 'Tunde Ayorinde', 'phone': '09013899455', 'image': 'images/tunde.PNG'}
  ],
  10: [
    {'name': 'Elijah Japhet', 'phone': '09047026458', 'image': 'images/Elijah.PNG'},
    {'name': 'Towolawi Praise', 'phone': '08121764986', 'image': 'images/Praise.jpg'}
  ],
  11: [
    {'name': 'Theophilos Adams', 'phone': '08129872640', 'image': 'images/Theo.jpg'}
  ],
};


  DateTime _selectedDay = DateTime.now();

  List<Map<String, String>> getTodayDuty() {
    int dayIndex =
        (_selectedDay.difference(DateTime(2025, 1, 1)).inDays % 11) + 1;
    return dutyRoster[dayIndex] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    final dutyPeople = getTodayDuty();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF), // Light purple background
      appBar: AppBar(
        backgroundColor: Colors.deepPurple.shade700,
        title: const Text('Duty Calendar'),
        centerTitle: true,
        elevation: 2,
      ),
      drawer: Drawer(
        child: Container(
          color: Colors.deepPurple.shade50,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.deepPurple.shade700,
                      Colors.blue.shade400
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: AssetImage('images/dan.png'), // Admin logo
                ),
                accountName: const Text("Admin •  Dan Intino"),
                accountEmail: const Text("09038475664"),
              ),
              ListTile(
                leading: const Icon(Icons.home, color: Colors.deepPurple),
                title: const Text('Home'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.settings, color: Colors.blue),
                title: const Text('Settings'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.login, color: Colors.deepPurple),
                title: const Text('Login'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TableCalendar(
              focusedDay: _selectedDay,
              firstDay: DateTime(2020),
              lastDay: DateTime(2030),
              calendarFormat: CalendarFormat.month,
              startingDayOfWeek: StartingDayOfWeek.monday,
              selectedDayPredicate: (day) => isSameDay(day, _selectedDay),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                });
              },
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple.shade800,
                ),
                leftChevronIcon:
                    Icon(Icons.chevron_left, color: Colors.blue.shade700),
                rightChevronIcon:
                    Icon(Icons.chevron_right, color: Colors.blue.shade700),
              ),
              calendarStyle: CalendarStyle(
                todayDecoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.deepPurple.shade400, Colors.blue.shade300],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                ),
                selectedDecoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.deepPurple.shade700, Colors.blue.shade500],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                ),
                weekendTextStyle: const TextStyle(color: Colors.redAccent),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'People on Duty',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.deepPurple.shade900,
              ),
            ),
            const SizedBox(height: 12),
            if (dutyPeople.isEmpty)
              const Center(child: Text("No duty assigned today.")),
            ...dutyPeople.map((person) => Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  elevation: 5,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  color: Colors.deepPurple.shade50,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: AssetImage(person['image']!),
                    ),
                    title: Text(
                      person['name'] ?? '',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(person['phone'] ?? ''),
                    trailing: IconButton(
                      icon: Icon(Icons.call,
                          color: Colors.deepPurple.shade700),
                      onPressed: () {
                        // Implement call functionality or copy number
                      },
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
