import 'package:flutter/material.dart';
import 'package:plntd/Dashboard.dart';
import 'package:plntd/Diagnosepage.dart';
import 'package:plntd/Librarypage.dart';
class Historypage extends StatelessWidget {
  const Historypage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top: 30),
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.green,
          shape: const CircleBorder(),
          child: const Icon(Icons.camera_alt, color: Colors.white, size: 30),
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

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "History",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 32,
                color: Color.fromARGB(255, 13, 92, 15),
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Your saved diagnosis results from previous \n scans",
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Text(
                        "0",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Total",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),

                  Column(
                    children: [
                      Text(
                        "0",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Confident",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),

                  Column(
                    children: [
                      Text(
                        "0",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Uncertain",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text("All", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),

            const SizedBox(height: 10),

            const Center(
              child: Text(
                "No matching history yet. Scan a plant and save it from diagnosis details",
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}