import Data.List (elemIndex)
import Data.Maybe (mapMaybe)

main :: IO ()
main = do
  input <- getContents
  print $ part1 input
  print $ part2 input

pattern :: String
pattern = "roygbv"

part1, part2 :: String -> Int
part1 = travel . mapMaybe (`elemIndex` pattern)
part2 = const 0

travel :: [Int] -> Int
travel ixs = sum $ zipWith step (0 : ixs) ixs
  where
    step a b = (b - a - 1) `mod` length pattern + 1
