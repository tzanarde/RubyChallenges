# Dada uma string que contém parênteses (), colchetes [] e chaves {},
# determine se todos estão corretamente balanceados e aninhados.
# Versão O(n)
# ----------------------------------------------------------------------

# TEST DATA
text = 'a{asd[f(234)23we]df}cxds'
# ---------

# CODE HERE
stack = []
balanced = true
brackets_pairs = { '}' => '{',
                   ']' => '[',
                   ')' => '(' }
opening_brackets = ['{', '[' ,'(']
closing_brackets = ['}', ']' ,')']

text.each_char do |char|
  if opening_brackets.include?(char)
    stack << char
  elsif closing_brackets.include?(char)
    if stack.last == brackets_pairs[char]
      stack.pop
    else
      balanced = false
      break
    end
  end
end
# ---------

# OUTPUT
puts balanced
# ------
