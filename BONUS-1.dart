enum Direction { north, east, south, west }
 
void main() {
  // Initial position {7, 3} and facing north
  int x = 7;
  int y = 3;
  Direction direction = Direction.north;

  // Example instruction sequence
  const instructions = "RAALAL";

  // Process the instructions and get the final position and direction
  for (final ch in instructions.trim().toUpperCase().split('')) {
    if (ch == 'R') {
      direction = Direction.values[(direction.index + 1) % Direction.values.length];
    } else if (ch == 'L') {
      direction = Direction.values[(direction.index - 1 + Direction.values.length) % Direction.values.length];
    } else if (ch == 'A') {
      switch (direction) {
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
  }

  // Print the final position and direction
  print("Final position: {$x, $y}");
  print("Facing: ${direction.toString().split('.').last.toUpperCase()}");
  
}