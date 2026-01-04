import 'package:flutter/material.dart';
import 'gamepage.dart';
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController team1Controller = TextEditingController();
  final TextEditingController team2Controller = TextEditingController();
  String team1 = "";
  String team2 = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Factile",
          style: TextStyle(fontWeight: FontWeight.bold,color:Colors.amber),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: const Icon(Icons.menu,color: Colors.amber),
            onPressed: () {

            },
          ),
        ],
      ),

      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.blueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 60),

            const Text(
              "Enter Team Names",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 25),

            TeamField(
              hint: "Team 1",
              color: Colors.redAccent,
              f: (value) {
                setState(() {
                  team1 = value;
                });
              },
            ),

            const SizedBox(height: 15),

            TeamField(
              hint: "Team 2",
              color: Colors.lightBlueAccent,
              f: (value) {
                setState(() {
                  team2 = value;
                });
              },
            ),

            const Spacer(),


            Padding(
              padding: const EdgeInsets.only(bottom: 180),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 60,
                    vertical: 14,
                  ),
                ),
                onPressed: (team1.isEmpty || team2.isEmpty)
                    ? null
                    : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GamePage(
                        team1: team1,
                        team2: team2,
                      ),
                    ),
                  );
                },
                child: const Text(
                  "START",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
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
class TeamField extends StatelessWidget {
  final String hint;
  final Color color;
  final Function(String) f;

  const TeamField({
    super.key, required this.hint,required this.color,required this.f});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      child: TextField(
        onChanged: f,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: color, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }}