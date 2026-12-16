# Dado um texto, retorne uma hash com a contagem de cada palavra.

text = "ola mundo ola"

word_count = Hash.new(0)

text.split(' ').each do |word|
  word_count[word] += 1
end

puts word_count