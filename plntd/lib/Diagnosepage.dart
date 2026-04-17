import 'package:flutter/material.dart';
import 'package:plntd/Dashboard.dart';
import 'package:plntd/Historypage.dart';
import 'package:plntd/Librarypage.dart';
class Diagnosepage extends StatelessWidget{
  const Diagnosepage ({Key? key}) : super(key: key);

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

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Diagnose",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 32,
                color: Color.fromARGB(255, 13, 92, 15),
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Use camera detection for live plant boxes, confidence scoring, and treatment guidance",
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),

            // Camera Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 207, 248, 213),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  // Camera icon container
                  Container(
                    height: 110,
                    width: 110,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      color: Color.fromARGB(255, 13, 92, 15),
                      size: 50,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Live Plant Diagnosis",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 13, 92, 15),
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Frame the plant clearly ing goodlighting. \n Plantum will detect the plant, classify \n disease risk, and suggest next actions",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Open Camera Button
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.play_arrow,
                        color: Colors.white,
                        size: 18,
                      ),
                      label: const Text(
                        "Open Camera",
                        style: TextStyle(fontSize: 17),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 13, 92, 15),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Row(
              children: [
                Icon(Icons.wb_sunny, color: Color.fromARGB(255, 13, 92, 15)),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Use natural light whenever possible.",
                    style: TextStyle(fontSize: 15),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            const Row(
              children: [
                Icon(Icons.crop_free, color: Color.fromARGB(255, 13, 92, 15)),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Keep leaves inside frame with \n minimal background clutter.",
                    style: TextStyle(fontSize: 15),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            const Row(
              children: [
                Icon(Icons.scanner, color: Color.fromARGB(255, 13, 92, 15)),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Scan each plant seperately for best accuracy.",
                    style: TextStyle(fontSize: 15),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}