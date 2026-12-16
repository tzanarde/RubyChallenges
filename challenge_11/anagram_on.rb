# Dadas duas strings, determine se uma é um anagrama da outra.
# Versão O(n)
# ----------------------------------------------------------------------

# TEST DATA
text_1 = 'amora'
text_2 = 'romaa'
# ---------

# CODE HERE
anagram = true
text_1_hash = Hash.new(0)
text_2_hash = Hash.new(0)

if text_1.size == text_2.size
  text_1.each_char { |char| text_1_hash[char] += 1 }
  text_2.each_char { |char| text_2_hash[char] += 1 }

  # text_1_hash.each do |char, count|
  #   if text_2_hash[char] != count
  #     anagram = false
  #     break
  #   end
  # end

  # OU

  anagram = false if text_1_hash != text_2_hash
else
  anagram = false
end
# ---------

# OUTPUT
puts anagram
# ------

