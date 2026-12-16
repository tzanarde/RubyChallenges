# Dado um texto, retorne o primeiro caractere que aparece apenas uma vez.

text = 'aabccd'

char_count = Hash.new(0)

text.each_char do |char|
  char_count[char] += 1
end

puts char_count.key(1)