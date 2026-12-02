import Data.List (group, sort, sortOn)

main :: IO ()
main = do
  input <- getContents
  print $ part1 input

part1 :: String -> Int
part1 = product . concatMap (take 1) . take 3 . sortOn (negate . length) . group . sort . map read . lines