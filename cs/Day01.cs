var input = Console.In.ReadToEnd().TrimEnd();
var lines = input.Split('\n');

Console.WriteLine(Part1(lines));
Console.WriteLine(Part2(lines));

static int Part1(string[] ls) => ls.Length;
static int Part2(string[] ls) => 0;
