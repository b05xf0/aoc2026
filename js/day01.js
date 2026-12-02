const input = require("fs").readFileSync(0, "utf8").trimEnd();
const lines = input.split("\n");

console.log(part1(lines));
console.log(part2(lines));

function part1(ls) { return ls.length; }
function part2(ls) { return 0; }
