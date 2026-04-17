import 'package:flutter/material.dart';
import 'package:plntd/Diagnosepage.dart';
import 'package:plntd/Historypage.dart';
import 'package:plntd/Librarypage.dart';

class Dashboard extends StatelessWidget{
  const Dashboard ({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //bottomappbar camera
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top: 30),
        child: FloatingActionButton(
          onPressed: (){},
          backgroundColor: Colors.green,
          shape: const CircleBorder(),
          child: const Icon(Icons.camera_alt, color: Colors.white, size: 30,),
        ),
      ),
      
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 5,
        child: SizedBox(
          height: 10,
          child: Row(
            children: [
              const Spacer(),
              GestureDetector(
                onTap: () {
                  // Home action
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Dashboard()),
                  );
                },
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.home, color: Colors.green),
                    Text("Home")
                  ],
                ),
              ),

              const Spacer(),

              GestureDetector(
                onTap: () {
                  // Diagnose action
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Diagnosepage()),
                  );
                },
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_box, color: Colors.green),
                    Text("Diagnose")
                  ],
                ),
              ),

              const Spacer(flex: 3),

              GestureDetector(
                onTap: () {
                  // Library action
                   Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Librarypage()),
                  );
                },
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.menu_book, color: Colors.green),
                    Text("Library")
                  ],
                ),
              ),

              const Spacer(),

              GestureDetector(
                onTap: () {
                  // History action
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Historypage()),
                  );
                },
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.history, color: Colors.green),
                    Text("History")
                  ],
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),

      //Listile For quick actions
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          topcard(context),
          const SizedBox(height: 24),
          const Text(
            'Quick Actions',
            style: TextStyle(
              color: Colors.green,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          //List of cards
          Card(
            color: const Color.fromARGB(255, 226, 253, 238),
            child: ListTile(
              onTap: () {
                //camera action
              },
              leading: const Icon(Icons.camera_alt, color: Colors.green),
              title: const Text('Start Live Diagnosis'),
              subtitle: const Text('Open camera and detect diseases in real time'),
            ),
          ),

          const SizedBox(height: 7),

          Card(
            color: const Color.fromARGB(255, 212, 221, 252),
            child: ListTile(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Librarypage()),
                  );
              },
              leading: const Icon(Icons.menu_book, color: Colors.green),
              title: const Text('View Detection Library'),
              subtitle: const Text('Browse plants and disease classes your model supports'),
            ),
          ),

          const SizedBox(height: 7),

          Card(
            color: const Color.fromARGB(255, 253, 227, 222),
            child: ListTile(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Historypage()),
                  );
              },
              leading: const Icon(Icons.history, color: Colors.green),
              title: const Text('Open History'),
              subtitle: const Text('Review previous scans and confidence levels'),
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'Recent Activity',
            style: TextStyle(
              color: Colors.green,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 241, 240, 240),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Text(
              'No scans yet, Start a diagnosis to populate history.',
              style: TextStyle(
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget topcard(BuildContext context){
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color.fromARGB(255, 42, 176, 46), Color.fromARGB(255, 67, 229, 151)]
        ),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.eco,color: Color.fromARGB(255, 22, 110, 57), size: 28),
              SizedBox(width: 10),
              Text("EggLance", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),

          const SizedBox(height: 10),

          const Text(
            "Professional plant disease detection with live camera analysis, scan history, and treatment-ready context.",
            style: TextStyle(color: Colors.white),
          ),

          const SizedBox(height: 10),
          
          ElevatedButton.icon(
            onPressed: () {
            },
            icon: const Icon(Icons.camera_alt),
            label: const Text("Start Diagnosing"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.green,
            ),
          ),
        ],
      ),
    );
  }
  
}