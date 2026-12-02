main :: IO ()
main = do
  input <- getContents
  let ls = lines input
  print (part1 ls)
  print (part2 ls)

part1, part2 :: [String] -> Int
part1 = length
part2 = const 0
