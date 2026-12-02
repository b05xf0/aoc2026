var input = Console.In.ReadToEnd().TrimEnd();

Console.WriteLine(Part1(input));

static long Part1(string xs) => xs
  .Split('\n')
  .Select(int.Parse)
  .ToArray()
  .CountBy(x => x)
  .OrderByDescending(x => x.Value)
  .Take(3)
  .Select(x => x.Key)
  .Aggregate(1L, (acc, id) => acc * id);
