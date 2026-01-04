import 'package:flutter/material.dart';
import 'grid.dart';
import 'database.dart';

class GamePage extends StatefulWidget {
  final String team1;
  final String team2;



  const GamePage({
    super.key,
    required this.team1,
    required this.team2,
  });

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  int sum = 0;
  int score1 = 0;
  int score2 = 0;

  bool load = false;

  final Set<String> usedCells = {};

  String cellKey (int category, int value) {
    return '$category-$value';
  }

  Question? selected;

  @override
  void initState() {
    super.initState();

    getCategories((ok) {
      if (!ok) {
        loaded(false);
        return;
      }
      getQuestions(loaded);
    });
  }

  void loaded(bool success) {
    setState(() {
      load = true;
      if (!success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('failed to load questions')),
        );
      }
    });
  }




  void addCorrect(int team) {
    if (selected == null) return;

    setState(() {
      if (team == 1) {
        score1 += sum;
      } else if (team == 2) {
        score2 += sum;
      }
      selected = null;
      sum = 0;
    });
  }

  void addWrong(int team) {
    if (selected == null) return;

    setState(() {
      if (team == 1) {
        score1 -= sum;
      } else if (team == 2) {
        score2 -= sum;
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    if (!load || headers.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Round 1",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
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

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: JeopardyGrid(
                  usedCells: usedCells,
                  headers: headers,
                  onCellPressed: (category, value) {

                  final String key = '$category-$value';
                  if (usedCells.contains(key)) return;

                  final q = findQuestion(category, value);
                  if (q == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Question not found')),
                    );
                    return;
                  }

                  setState(() {
                    usedCells.add(key);
                    selected = q;
                    sum = q.value;
                  });
                  },
                ),
              ),
            ),

               Container(
                width: double.infinity,
                height:160,
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    selected == null
                        ? ""
                        : selected!.question + '\n' + selected!.answer,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.amber
                    ),
                  ),
                ),
              ),



            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(22),
                  topRight: Radius.circular(22),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TeamCard(
                      name: widget.team1,
                      score: score1,
                      mainColor: Colors.redAccent,
                      onCorrect: () => addCorrect(1),
                      onWrong: () => addWrong(1),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TeamCard(
                      name: widget.team2,
                      score: score2,
                      mainColor: Colors.lightBlueAccent,
                      onCorrect: () => addCorrect(2),
                      onWrong: () => addWrong(2),
                    ),
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


}
class TeamCard extends StatelessWidget {
  final String name;
  final int score;
  final Color mainColor;
  final Function() onCorrect;
  final Function() onWrong;

  const TeamCard({
    super.key,required this.name,required this.score,required this.mainColor,required this.onCorrect,required this.onWrong});

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: mainColor, width: 2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            name,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),


          Text(
            "$score \$ ",
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.amber
            ),
          ),



          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.all(12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: onCorrect,
                child: const Icon(Icons.check, color: Colors.white),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.all(12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: onWrong,
                child: const Icon(Icons.close, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
