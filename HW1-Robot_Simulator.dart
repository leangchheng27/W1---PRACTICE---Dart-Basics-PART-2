// ...existing code...
enum Direction { north, east, south, west }

class Robot {
  int x;
  int y;
  Direction dir;

  Robot(this.x, this.y, this.dir);

  String dirName() => dir.toString().split('.').last.toUpperCase();

  void turnRight() {
    dir = Direction.values[(dir.index + 1) % Direction.values.length];
  }

  void turnLeft() {
    dir = Direction.values[(dir.index - 1 + Direction.values.length) % Direction.values.length];
  }

  void advance() {
    switch (dir) {
      case Direction.north:
        y += 1;
        break;
      case Direction.east:
        x += 1;
        break;
      case Direction.south:
        y -= 1;
        break;
      case Direction.west:
        x -= 1;
        break;
    }
  }

  String state() => 'Position: {$x, $y}, Facing: ${dirName()}';
}

void executeWithTrace(Robot robot, String instructions) {
  final chars = instructions.trim().toUpperCase().split('');
  print('Start -> ${robot.state()}');
  for (var i = 0; i < chars.length; i++) {
    final ch = chars[i];
    print('\nStep ${i + 1}: instruction = \'$ch\'');
    print('  Before -> ${robot.state()}');

    if (ch == 'R') {
      robot.turnRight();
      print('  Action -> Turn Right');
    } else if (ch == 'L') {
      robot.turnLeft();
      print('  Action -> Turn Left');
    } else if (ch == 'A') {
      robot.advance();
      print('  Action -> Advance (move 1 step forward)');
    } else {
      print('  Action -> IGNORED (invalid instruction)');
    }

    print('  After  -> ${robot.state()}');
  }

  print('\nEnd   -> ${robot.state()}');
}

void main() {
  final robot = Robot(4, 1, Direction.north);
  final instructions = 'AARAARALA';

  executeWithTrace(robot, instructions);
}

