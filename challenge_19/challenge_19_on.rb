# Dada uma frase, inverta as letras de cada palavra que começa com uma vogal
# (a, e, i, o, u — maiúscula ou minúscula).
# Versão O(n)
# ----------------------------------------------------------------------

text = 'palavra estante ruby livro auto'

puts text.downcase.split.map { |word| %w[a e i o u].include?(word[0]) ? word.reverse : word}.join(' ')
