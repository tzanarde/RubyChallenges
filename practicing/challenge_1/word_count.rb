# Dado um texto (string), conte quantas vezes cada palavra aparece.
# Versão O(n)
# ----------------------------------------------------------------------

text = 'o grande texto de exemplo do desafio que tem o texto grande e o desafio maior ainda ainda'

words_count = Hash.new(0)

text.split(' ').each do |word|
  words_count[word] += 1
end

puts words_count.sort_by { |key, value| value }.reverse.to_h