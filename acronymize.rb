# Objective's for today
#  0. Get yesterday code                      ✅
#  1. Use rspec to test our code              ✅
#  2. Organize our files                      ✅
#  3. Refactor our code with a certain method ✅

def acronymize(sentence)
  words = sentence.split
  # acronym = []
  acronym = words.map {|word| word[0].upcase}
  acronym.join
end