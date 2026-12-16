text = '({zxc{[()]}[{asd}()]})'

brackets = ['{', '[', '(', '}', ']', ')']
brackets_pairs = { '}' => '{',
                   ']' => '[',
                   ')' => '('}
stack = []
balanced = true

text.each_char do |char|
  next unless brackets.include?(char)
  next stack << char if brackets_pairs.values.include?(char)
  next stack.pop if brackets_pairs.keys.include?(char) && stack.last == brackets_pairs[char]
  
  balanced = false
  break
end

balanced = false if stack.size.positive?

puts balanced
