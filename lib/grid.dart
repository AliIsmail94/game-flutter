import 'package:flutter/material.dart';
import 'gamepage.dart';

class JeopardyCell extends StatefulWidget {
  final bool isHeader;
  final bool isUsed;
  final String text;
  final VoidCallback quest;

  const JeopardyCell({
    super.key,
    required this.isUsed,
    required this.isHeader,
    required this.text,
    required this.quest,
  });

  @override
  State<JeopardyCell> createState() => _JeopardyCellState();
}

class _JeopardyCellState extends State<JeopardyCell> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.isHeader || widget.isUsed ? null : widget.quest,
      style: ElevatedButton.styleFrom(
        backgroundColor: widget.isHeader ? Colors.blue.shade900 : Colors.blue,
        disabledBackgroundColor: Colors.blue.shade900,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Text(
        widget.text,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: widget.isHeader ? Colors.white : Colors.yellow,
          fontWeight: FontWeight.bold,
          fontSize: widget.isHeader ? 12 : 20,
        ),
      ),
    );
  }
}

/////////////////////////////////////////////////////////////////

class JeopardyGrid extends StatefulWidget {
  final List<String> headers;
  final void Function(String category, int value) onCellPressed;
  final Set<String> usedCells;

  const JeopardyGrid({
    super.key,
    required this.headers,
    required this.onCellPressed,
    required this.usedCells,
  });

  @override
  State<JeopardyGrid> createState() => _JeopardyGridState();
}

class _JeopardyGridState extends State<JeopardyGrid> {
  @override


  @override
  Widget build(BuildContext context) {
    const int columns = 5;
    const int rows = 6;
    const int totalCells = columns * rows;

    return GridView.builder(
      itemCount: totalCells,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 1.15,
      ),
      itemBuilder: (context, index) {
        final int row = index ~/ columns;
        final int col = index % columns;


        if (row == 0) {
          return JeopardyCell(
            isHeader: true,
            isUsed: false,
            text: widget.headers[col],
            quest: () {},
          );
        }


        final String category = widget.headers[col];
        final int value = row * 100;

        final String key = '$category-$value';
        final bool isUsed = widget.usedCells.contains(key);

        return JeopardyCell(
          isHeader: false,
          isUsed: isUsed,
          text: isUsed ? '' : '\$$value',
          quest: () => widget.onCellPressed(category, value),
        );
      },
    );
  }
}
