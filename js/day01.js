const input = require("fs").readFileSync(0, "utf8").trimEnd();

console.log(part1(input));

function part1(xs) {
  return xs
    .split("\n")
    .map(Number)
    .reduce((m, x) => m.set(x, (m.get(x) ?? 0) + 1), new Map())
    .entries()
    .toArray()
    .sort((a, b) => b[1] - a[1])
    .slice(0, 3)
    .map(([id]) => id)
    .reduce((acc, id) => acc * id, 1);
}