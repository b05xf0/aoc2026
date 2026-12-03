const input = require("fs").readFileSync(0, "utf8").trimEnd();

console.log(part1(input));
console.log(part2(input));

function part1(input) {
  return productOfTop3((a, b) => b[1] - a[1], input)
}

function part2(input) {
  return productOfTop3((a, b) => a[1] - b[1], input)
}

function productOfTop3(orderBy, input) {
  return input
    .split("\n")
    .map(Number)
    .reduce((m, x) => m.set(x, (m.get(x) ?? 0) + 1), new Map())
    .entries()
    .toArray()
    .sort(orderBy)
    .slice(0, 3)
    .map(([id]) => id)
    .reduce((acc, id) => acc * id, 1);
}