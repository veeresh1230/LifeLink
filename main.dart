import 'package:flutter/material.dart';

void main() {
  runApp(TaskApp());
}

class TaskApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0; // bottom navigation index

  // Two screens: Dashboard + Timeline
  final List<Widget> _screens = [
    DashboardScreen(),
    TimelineScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: _screens[_selectedIndex],
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today), label: "Timeline"),
        ],
      ),
    );
  }
}

//
// Dashboard Screen
//
class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Hi, Amanda!",
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black)),
              CircleAvatar(
                backgroundImage: AssetImage("assets/avatar.png"),
              ),
            ],
          ),
          SizedBox(height: 20),

          // Premium Card
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Go Premium\nGet unlimited access",
                    style: TextStyle(color: Colors.white)),
                Icon(Icons.arrow_forward, color: Colors.blue),
              ],
            ),
          ),
          SizedBox(height: 20),

          // Task Grid
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                taskCard("Personal", "3 left | 1 done", Colors.orange[100]),
                taskCard("Work", "2 left | 8 done", Colors.pink[100]),
                taskCard("Health", "1 left | 0 done", Colors.blue[100]),
                addCard(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget taskCard(String title, String subtitle, Color? color) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          Spacer(),
          Text(subtitle),
        ],
      ),
    );
  }

  Widget addCard() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Icon(Icons.add, size: 40, color: Colors.grey),
      ),
    );
  }
}

//
// Timeline Screen
//
class TimelineScreen extends StatelessWidget {
  final List<Map<String, String>> tasks = [
    {"time": "9:00 am", "task": "Go for a walk with dog"},
    {"time": "10:00 am", "task": "Shot on Dribbble"},
    {"time": "2:00 pm", "task": "Call with client"},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Personal Tasks",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text("You have ${tasks.length} tasks today"),
          SizedBox(height: 20),

          // Timeline
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: Text(tasks[index]["time"]!,
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    title: Text(tasks[index]["task"]!,
                        style: TextStyle(fontSize: 16)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
