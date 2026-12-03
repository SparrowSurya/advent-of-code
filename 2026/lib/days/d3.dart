import '../day.dart';

class Day03 extends Day {
  const Day03(): super(3);

  List<String> parse(String input) {
    return input.split('\n').toList();
  }

  int countSquares(List<String> grid, int r0, int c0) {
    if (grid[r0][c0] == '.') {
      return 0;
    }

    final rows = grid.length;
    final cols = grid[0].length;

    int count = 0;
    int k = 1;
    while (r0+k < rows && c0+k < cols) {
      if (grid[r0+k][c0+k] == '#' && grid[r0][c0+k] == '#' && grid[r0+k][c0] == '#') {
        count++;
      }
      k++;
    }

    return count;
  }

  @override
  int part1(String input) {
    final grid = parse(input);
    final rows = grid.length;
    final cols = grid[0].length;

    int count = 0;
    for (int r=0; r<rows; r++) {
      for (int c=0; c<cols; c++) {
        count += countSquares(grid, r, c);
      }
    }

    return count;
  }

  @override
  int part2(String input) {
    final grid = parse(input);
    final rows = grid.length;
    final cols = grid[0].length;

    int count = 0;
    int a = 0;
    while (a < rows*cols) {
      final ar = a ~/ cols;
      final ac = a % cols;

      a += 1;
      if (grid[ar][ac] != '#') {
        continue;
      }

      for (int br=ar+1; br<rows; br++) {
        for (int bc=ac+1; bc<cols; bc++) {

          if (grid[br][bc] != '#') {
            continue;
          }

          int xr = br-ar;
          int xc = bc-ac;

          int cr = br+xc;
          int cc = bc-xr;

          int dr = cr-xr;
          int dc = cc-xc;

          if (
            (0 <= cr && cr < rows) &&
            (0 <= cc && cc < cols) &&
            (0 <= dr && dr < rows) &&
            (0 <= dc && dc < cols) &&

            grid[cr][cc] == '#' &&
            grid[dr][dc] == '#'
          ) {
            count++;
          }
        }
      }
    }

    count += part1(input);
    return count;
  }
}
