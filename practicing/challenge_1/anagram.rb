# Retorne true se duas palavras são anagramas.

word1 = 'roma'
word2 = 'amor'

word1_hash = Hash.new(0)
word2_hash = Hash.new(0)

word1.each_char do |char|
  word1_hash[char] += 1
end

word2.each_char do |char|
  word2_hash[char] += 1
end

puts word1_hash == word2_hash