import 'package:flutter/material.dart';
import 'dart:math';

class Pillar {
  final String name;
  final Color color;
  final IconData icon;
  final String info;
  Pillar(this.name, this.color, this.icon, this.info);
}

final List<Pillar> pillars = [
  Pillar('Sleep', Colors.indigo, Icons.nightlight_round, 'Good sleep is important for your mental health.'),
  Pillar('Nutrition', Colors.green, Icons.restaurant, 'Healthy food helps you stay fit.'),
  Pillar('Exercise', Colors.orange, Icons.directions_run, 'Moving gives you energy and a better mood.'),
  Pillar('Relaxation', Colors.purple, Icons.spa, 'Relaxing helps you reduce stress.'),
  Pillar('Social contact', Colors.red, Icons.people, 'Spending time with others is important for your wellbeing.'),
  Pillar('Focus', Colors.blue, Icons.center_focus_strong, 'Focus helps you reach your goals.'),
  Pillar('Self-reflection', Colors.teal, Icons.psychology, 'Reflecting helps you grow.'),
  Pillar('Positivity', Colors.yellow.shade700, Icons.emoji_emotions, 'Positive thinking makes you stronger.'),
];

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> challenges = [
    'Walk 10,000 steps',
    'Drink 2 liters of water',
    'Do 30 minutes of exercise',
    'Eat 5 servings of fruits/vegetables',
    'Sleep at least 7 hours'
  ];
  List<bool> completed = [false, false, false, false, false];
  int selectedIndex = 0;
  bool isAdmin = false;
  List<int> weeklyCheckIn = List.filled(8, 0);
  final tips = [
    "Taking a walk outside can boost your mood.",
    "Drinking enough water helps your concentration.",
    "A good night's sleep improves your mental health.",
    "Talking to friends can help you feel better.",
    "Taking short breaks increases your productivity.",
    "Practicing gratitude can make you happier.",
    "Deep breathing reduces stress.",
    "Laughing is good for your brain."
  ];

  // Picked once, so the tip doesn't change every time the screen rebuilds.
  late final String tipOfTheDay = tips[Random().nextInt(tips.length)];

  bool get allChallengesDone => challenges.isNotEmpty && completed.every((done) => done);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    isAdmin = args != null && args['isAdmin'] == true;
  }

  void _editChallenges() async {
    if (!isAdmin) return;
    final result = await showDialog<List<String>>(
      context: context,
      builder: (context) {
        List<String> temp = List.from(challenges);
        TextEditingController controller = TextEditingController();
        return AlertDialog(
          title: Text('Edit Challenges'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ...temp.asMap().entries.map((e) => Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        initialValue: e.value,
                        onChanged: (v) => temp[e.key] = v,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        temp.removeAt(e.key);
                        Navigator.pop(context, temp);
                      },
                    ),
                  ],
                )),
                TextField(
                  controller: controller,
                  decoration: InputDecoration(hintText: 'Add new'),
                )
              ],
            ),
          ),
          actions: [
            TextButton(
              child: Text('Add'),
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  temp.add(controller.text);
                  Navigator.pop(context, temp);
                }
              },
            ),
            TextButton(
              child: Text('Done'),
              onPressed: () => Navigator.pop(context, temp),
            )
          ],
        );
      },
    );
    if (result != null) {
      setState(() {
        challenges = result;
        completed = List.generate(challenges.length, (_) => false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('MA Fit'),
        actions: [
          IconButton(
            icon: Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, '/profile', arguments: {'isAdmin': isAdmin}),
          )
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.health_and_safety), label: 'Help'),
        ],
        currentIndex: selectedIndex,
        selectedItemColor: Color(0xFFF500DD),
        unselectedItemColor: Colors.grey.shade400,
        onTap: (i) {
          // Profile and Help open as separate screens, so Home stays selected here.
          if (i == 1) Navigator.pushNamed(context, '/profile', arguments: {'isAdmin': isAdmin});
          if (i == 2) Navigator.pushNamed(context, '/mental_health');
        },
      ),
      body: ListView(
        children: [
          SizedBox(height: 16),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Welcome back!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFFF500DD))),
                SizedBox(height: 8),
                Text('Let\'s focus on your mental health today', style: TextStyle(fontSize: 14, color: Colors.grey.shade600))
              ],
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              color: Color(0xFF2596BE),
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.lightbulb, color: Colors.yellow, size: 40),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tip of the day', style: TextStyle(fontSize: 12, color: Colors.white70)),
                        SizedBox(height: 4),
                        Text(tipOfTheDay, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white), maxLines: 2, overflow: TextOverflow.ellipsis)
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          if (allChallengesDone)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                color: Colors.amber,
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.emoji_events, color: Colors.orange, size: 48),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('MA Fit badge earned!', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                          Text('You completed all of today\'s challenges', style: TextStyle(fontSize: 12, color: Colors.white70))
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
                      builder: (c) => _CheckInSheet(weeklyCheckIn, (v) => setState(() => weeklyCheckIn = v)),
                    ),
                    child: Container(
                      color: Color(0xFFF500DD),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Column(
                        children: [
                          Icon(Icons.assignment_turned_in, color: Colors.white, size: 28),
                          SizedBox(height: 8),
                          Text('Weekly Check-In', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12), textAlign: TextAlign.center)
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/mental_health'),
                    child: Container(
                      color: Colors.red,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Column(
                        children: [
                          Icon(Icons.health_and_safety, color: Colors.white, size: 28),
                          SizedBox(height: 8),
                          Text('Get Help', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12), textAlign: TextAlign.center)
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text('8 Pillars of Wellbeing', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFF500DD))),
          ),
          SizedBox(height: 12),
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 12),
              itemCount: pillars.length,
              separatorBuilder: (_, __) => SizedBox(width: 10),
              itemBuilder: (c, i) => GestureDetector(
                onTap: () => showDialog(
                  context: c,
                  builder: (c) => AlertDialog(
                    title: Text(pillars[i].name),
                    content: Text(pillars[i].info),
                    actions: [TextButton(child: Text('Close'), onPressed: () => Navigator.pop(c))]
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 68,
                      height: 68,
                      decoration: BoxDecoration(color: pillars[i].color, borderRadius: BorderRadius.circular(12)),
                      child: Center(child: Icon(pillars[i].icon, color: Colors.white, size: 36)),
                    ),
                    SizedBox(height: 4),
                    Container(
                      width: 68,
                      child: Text(pillars[i].name, style: TextStyle(color: Color(0xFFF500DD), fontSize: 11, fontWeight: FontWeight.w600), textAlign: TextAlign.center, overflow: TextOverflow.ellipsis, maxLines: 1)
                    )
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Today\'s Challenges', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFF500DD))),
                if (isAdmin) IconButton(icon: Icon(Icons.edit, color: Color(0xFFF500DD)), onPressed: _editChallenges)
              ],
            ),
          ),
          SizedBox(height: 12),
          ...challenges.asMap().entries.map((e) => Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Container(
              color: completed[e.key] ? Colors.green.shade50 : Colors.white,
              padding: EdgeInsets.all(12),
              child: ListTile(
                leading: Container(width: 50, height: 50, decoration: BoxDecoration(color: Color(0xFFF500DD), borderRadius: BorderRadius.circular(10)), child: Icon(Icons.task_alt, color: Colors.white)),
                title: Text(e.value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87, decoration: completed[e.key] ? TextDecoration.lineThrough : null)),
                trailing: GestureDetector(
                  onTap: () => setState(() {
                    completed[e.key] = !completed[e.key];
                  }),
                  child: Icon(completed[e.key] ? Icons.check_circle : Icons.check_circle_outline, color: completed[e.key] ? Colors.green : Color(0xFFF500DD), size: 32)
                ),
              ),
            ),
          )),
          SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _CheckInSheet extends StatefulWidget {
  final List<int> initial;
  final Function(List<int>) onSave;
  _CheckInSheet(this.initial, this.onSave);
  
  @override
  State<_CheckInSheet> createState() => _CheckInSheetState();
}

class _CheckInSheetState extends State<_CheckInSheet> {
  late List<int> temp;
  
  @override
  void initState() {
    super.initState();
    temp = List.from(widget.initial);
  }

  @override
  Widget build(BuildContext context) => Container(
    color: Color(0xFFF500DD),
    padding: EdgeInsets.all(24),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Weekly Check-In', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
        SizedBox(height: 24),
        Container(
          constraints: BoxConstraints(maxHeight: 400),
          child: ListView.builder(
            itemCount: pillars.length,
            itemBuilder: (c, i) => Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(pillars[i].name, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                        child: Text('${temp[i]}/10', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white))
                      )
                    ],
                  ),
                  SizedBox(height: 8),
                  SliderTheme(
                    data: SliderThemeData(
                      trackHeight: 8,
                      thumbShape: RoundSliderThumbShape(enabledThumbRadius: 12),
                      activeTrackColor: Colors.white,
                      inactiveTrackColor: Colors.white.withOpacity(0.3),
                      thumbColor: Colors.white
                    ),
                    child: Slider(
                      value: temp[i].toDouble(),
                      min: 0,
                      max: 10,
                      divisions: 10,
                      onChanged: (v) => setState(() => temp[i] = v.round())
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 24),
        Row(
          children: [
            Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Color(0xFFF500DD)), onPressed: () => Navigator.pop(context), child: Text('Cancel'))),
            SizedBox(width: 12),
            Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Color(0xFFF500DD)), onPressed: () { widget.onSave(temp); Navigator.pop(context); }, child: Text('Save')))
          ],
        )
      ],
    ),
  );
}
