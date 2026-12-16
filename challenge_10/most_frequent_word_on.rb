# Dado um texto (string), encontre a palavra que mais aparece.
# Se houver empate, retorne qualquer uma das mais frequentes.
# Versão O(n)
# ----------------------------------------------------------------------

# TEST DATA
text = 'ruby ruby a a a a ruby ruby ruby on rails'
# ---------

# CODE HERE
text_array = text.downcase.split(' ')
text_hash = Hash.new(0)
most_frequent_word_count = 0
most_frequent_word = ''

text_array.each do |word|
  text_hash[word] += 1
  if text_hash[word] > most_frequent_word_count
    most_frequent_word_count = text_hash[word]
    most_frequent_word = word
  end
end
# ---------

# OUTPUT
puts most_frequent_word
# ------

