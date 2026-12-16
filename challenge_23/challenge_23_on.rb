# Dada uma lista de palavras, agrupe-as por tamanho (quantidade de letras).
# Versão O(n)
# ----------------------------------------------------------------------

words = ["sol", "lua", "estrela", "mar", "vento"]

organized_words = Hash.new { |h, k| h[k] = [] }

words.each { |word| organized_words[word.size] << word }

puts organized_words
