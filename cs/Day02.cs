var input = Console.In.ReadToEnd().TrimEnd();

Console.WriteLine(Part1(input));
Console.WriteLine(Part2(input));

const string pattern = "roygbv";

static long Part1(string input) => Travel([.. input.Select(c => pattern.IndexOf(c)).Where(i => i >= 0)]);
static long Part2(string input) => 0;

static long Step(int from, int to) => Mod(to - from - 1, pattern.Length) + 1;

static int Mod(int n, int m) => (n % m + m) % m;

static long Travel(int[] indices) => ((int[])[0, .. indices])
  .Zip(indices)
  .Sum(pair => Step(pair.First, pair.Second));