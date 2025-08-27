import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Map<int, List<Map<String, String>>> dutyRoster = {
    1: [
      {
        'name': 'Taiye Otaru',
        'phone': '09018232506',
        'whatsapp': '2348144883863',
        'image': 'images/Taye.PNG'
      },
      {
        'name': 'Godwin Ikeyi',
        'phone': '07054477294',
        'whatsapp': '2347054477294',
        'image': 'images/Godwin.PNG'
      }
    ],
    2: [
      {
        'name': 'Peter Osadolor',
        'phone': '07012024213',
        'whatsapp': '2348135744916',
        'image': 'images/Peter.PNG'
      }
    ],
    3: [
      {
        'name': 'John Igoche',
        'phone': '08108714001',
        'whatsapp': '2348108714001',
        'image': 'images/John.PNG'
      }
    ],
    4: [
      {
        'name': 'Harrison Onigba',
        'phone': '09076505820',
        'whatsapp': '2349076505820',
        'image': 'images/Harrison.PNG'
      }
    ],
    5: [
      {
        'name': 'Chioma Lazarus',
        'phone': '09115903477',
        'whatsapp': '2348134385830',
        'image': 'images/chylaz.PNG'
      },
      {
        'name': 'Jonah Daniel',
        'phone': '09122864143',
        'whatsapp': '2348066786248',
        'image': 'images/Jonah.PNG'
      }
    ],
    6: [
      {
        'name': 'Chibuikem Nwaogu',
        'phone': '09124573337',
        'whatsapp': '2349067054257',
        'image': 'images/Rex.PNG'
      },
      {
        'name': 'Ever Anubi',
        'phone': '09077230193',
        'whatsapp': '2347031657237',
        'image': 'images/Ever.PNG'
      }
    ],
    7: [
      {
        'name': 'Kingsley Leo',
        'phone': '08129426608',
        'whatsapp': '2348129426608',
        'image': 'images/Leo.PNG'
      },
      {
        'name': 'Oshoma Abubakar',
        'phone': '09015380166',
        'whatsapp': '2349015380166',
        'image': 'images/Oshoma.PNG'
      }
    ],
    8: [
      {
        'name': 'Kehinde Oluwatayo',
        'phone': '09112983969',
        'whatsapp': '2348068612356',
        'image': 'images/Kehinde.PNG'
      }
    ],
    9: [
      {
        'name': 'Tunde Ayorinde',
        'phone': '09013899455',
        'whatsapp': '2348167062536',
        'image': 'images/tunde.PNG'
      }
    ],
    10: [
      {
        'name': 'Elijah Japhet',
        'phone': '09047026458',
        'whatsapp': '2349047026458',
        'image': 'images/Elijah.PNG'
      },
      {
        'name': 'Towolawi Praise',
        'phone': '08121764986',
        'whatsapp': '2348136524198',
        'image': 'images/Praise.jpg'
      }
    ],
    11: [
      {
        'name': 'Theophilus Adams',
        'phone': '08129872640',
        'whatsapp': '2348129872640',
        'image': 'images/Theo.jpg'
      }
    ],
  };

  DateTime _selectedDay = DateTime.now();

  List<Map<String, String>> getTodayDuty() {
    int dayIndex = (_selectedDay.difference(DateTime(2025, 1, 1)).inDays % 11) + 1;
    return dutyRoster[dayIndex] ?? [];
  }

  /// Open Google Drive folder in app first, fallback to browser
  Future<void> _openGoogleDriveFolder() async {
    const folderUrl =
        'https://drive.google.com/drive/folders/1dhJZYr7yHdHzIg1Be1vZ9ieRq0o-oYaX';
    final Uri uri = Uri.parse(folderUrl);

    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open Google Drive folder')),
        );
      }
    }
  }

  /// Open WhatsApp separately with app fallback
  Future<void> _openWhatsApp(String number) async {
    final Uri whatsappUrlApp = Uri.parse("whatsapp://send?phone=$number");
    final Uri whatsappUrlWeb = Uri.parse("https://wa.me/$number");

    try {
      await launchUrl(whatsappUrlApp, mode: LaunchMode.externalApplication);
    } catch (_) {
      if (await canLaunchUrl(whatsappUrlWeb)) {
        await launchUrl(whatsappUrlWeb, mode: LaunchMode.externalApplication);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open WhatsApp')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final dutyPeople = getTodayDuty();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),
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
                    colors: [Colors.deepPurple.shade700, Colors.blue.shade400],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                currentAccountPicture: const CircleAvatar(
                  backgroundImage: AssetImage('images/dan.PNG'),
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
                leading: const Icon(Icons.table_chart, color: Colors.green),
                title: const Text('Duty Data (Google Sheet)'),
                onTap: () async {
                  Navigator.pop(context);
                  await _openGoogleDriveFolder();
                },
              ),
              // ListTile(
              //   leading: const Icon(Icons.cloud, color: Colors.blue),
              //   title: const Text('Weather Forecast'),
              //   // onTap: () {
              //   //   Navigator.pop(context);
                  
              //   // },
              // ),
              ListTile(
                leading: const Icon(Icons.login, color: Colors.deepPurple),
                title: const Text(''),
                onTap: () {
                  Navigator.pop(context);
                 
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
                leftChevronIcon: Icon(Icons.chevron_left, color: Colors.blue.shade700),
                rightChevronIcon: Icon(Icons.chevron_right, color: Colors.blue.shade700),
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
            ...dutyPeople.map(
              (person) => Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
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
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.call, color: Colors.deepPurple.shade700),
                        onPressed: () async {
                          final phoneNumber = person['phone'] ?? '';
                          final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);

                          if (await canLaunchUrl(phoneUri)) {
                            await launchUrl(phoneUri);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Could not launch dialer')),
                            );
                          }
                        },
                      ),
                      IconButton(
                        icon: const FaIcon(FontAwesomeIcons.whatsapp, color: Colors.green),
                        onPressed: () async {
                          final whatsappNumber = person['whatsapp'] ?? '';
                          await _openWhatsApp(whatsappNumber);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
