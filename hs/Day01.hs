import Data.List (group, sort, sortOn)

main :: IO ()
main = do
  input <- getContents
  print $ part1 input
  print $ part2 input

part1, part2 :: String -> Int
part1 = productOfTop3 negate
part2 = productOfTop3 id

productOfTop3 :: (Int -> Int) -> String -> Int
productOfTop3 orderBy = product . concatMap (take 1) . take 3 . sortOn (orderBy . length) . group . sort . map read . lines