# Dada uma frase, inverta as letras de cada palavra, mas mantenha a ordem
# das palavras. Somente para palavras com mais de 3 letras
# Versão O(n)
# ----------------------------------------------------------------------

text = 'ruby é bom'

puts text.split.map { |word| word.size > 3 ? word.reverse : word}.join(' ')
