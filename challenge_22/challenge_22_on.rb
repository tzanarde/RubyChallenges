# Dada uma lista de palavras, agrupe-as por sua letra inicial.
# Exemplo: ["banana", "batata", "uva", "urso", "manga"]
# Versão O(n)
# ----------------------------------------------------------------------

words = ["banana", "batata", "uva", "urso", "manga"]

organized_words = Hash.new { |h, k| h[k] = [] }

words.each { |word| organized_words[word[0]] << word }

puts organized_words