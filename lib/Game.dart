import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Game extends StatefulWidget {
  const Game({required this.player1, required this.player2, Key? key}) : super(key: key);

  final String player1;
  final String player2;

  @override
  State<Game> createState() => _GameState();
}

class _GameState extends State<Game> {
  final String player1val = "X";
  final String player2val = "O";

  late String currentPlayer;
  late String currentPlayerval;
  bool gameOver = false;
  late List<String> board;

  final LinearGradient linear = const LinearGradient(
    colors: [Color(0xFF5A0DF3), Color(0xFF261765)],
    stops: [0.0, 1.0],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  @override
  void initState() {
    super.initState();
    initializeGame();
  }

  void changeTurn() {
    setState(() {
      if (currentPlayerval == player1val) {
        currentPlayerval = player2val;
        currentPlayer = '${widget.player2}(O)';
      } else {
        currentPlayerval = player1val;
        currentPlayer = '${widget.player1}(X)';
      }
    });
  }

  void winningCheck() {
    const List<List<int>> winningPatterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (final pattern in winningPatterns) {
      final pos0 = board[pattern[0]];
      final pos1 = board[pattern[1]];
      final pos2 = board[pattern[2]];

      if (pos1.isNotEmpty && pos0 == pos1 && pos1 == pos2) {
        gameOver = true;
        showGameOverDialog(pos1 == "X"
            ? "${widget.player1} Wins!"
            : "${widget.player2} Wins!");
        return;
      }
    }
  }

  void checkForDraw() {
    if (gameOver) return;

    if (board.every((cell) => cell.isNotEmpty)) {
      gameOver = true;
      showGameOverDialog("It's a Draw!");
    }
  }

  void showGameOverDialog(String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF5A0DF3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        title: const Text(
          'Game Over',
          style: TextStyle(
            fontSize: 40,
            color: Color(0xFFE6C621),
            fontWeight: FontWeight.w900,
          ),
          textAlign: TextAlign.center,
        ),
        content: Text(
          message,
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              elevation: 5,
              backgroundColor: const Color(0xFFE6C621),
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
              setState(initializeGame);
            },
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.restart_alt, size: 30, color: Colors.white),
                SizedBox(width: 8),
                Text(
                  'Restart',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void initializeGame() {
    currentPlayer = '${widget.player1}(X)';
    currentPlayerval = player1val;
    gameOver = false;
    board = List.filled(9, "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(gradient: linear),
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 95),
                Column(
                  children: [
                    Text(
                      'Turn:',
                      style: GoogleFonts.roboto(
                        textStyle: const TextStyle(
                          color: Color(0xFFE6C621),
                          fontWeight: FontWeight.w900,
                          fontSize: 60,
                        ),
                      ),
                    ),
                    Text(
                      currentPlayer,
                      style: GoogleFonts.roboto(
                        textStyle: const TextStyle(
                          color: Color(0xFFE6C621),
                          fontWeight: FontWeight.w900,
                          fontSize: 45,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: MediaQuery.of(context).size.height / 2,
                  height: MediaQuery.of(context).size.height / 2,
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                    ),
                    itemCount: board.length,
                    itemBuilder: (context, index) => GestureDetector(
                      onTap: () {
                        if (gameOver || board[index].isNotEmpty) return;

                        setState(() {
                          board[index] = currentPlayerval;
                          changeTurn();
                          winningCheck();
                          checkForDraw();
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: const Color(0xFF221355),
                        ),
                        child: Center(
                          child: Text(
                            board[index],
                            style: GoogleFonts.roboto(
                              textStyle: const TextStyle(
                                color: Color(0xFFE6C621),
                                fontSize: 65,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}