var input = Console.In.ReadToEnd().TrimEnd();

Console.WriteLine(Part1(input));
Console.WriteLine(Part2(input));

static long Part1(string input) => ProductOfTop3(count => -count, input);
static long Part2(string input) => ProductOfTop3(count => count, input);

static long ProductOfTop3(Func<int, int> orderBy, string input) => input
  .Split('\n')
  .Select(int.Parse)
  .CountBy(id => id)
  .OrderBy(entry => orderBy(entry.Value))
  .Take(3)
  .Select(entry => entry.Key)
  .Aggregate(1L, (acc, id) => acc * id);