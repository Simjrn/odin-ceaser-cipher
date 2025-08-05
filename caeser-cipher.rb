def caeser-cipher(string, shift)
  result = []
  string = string.split("")
  string.each_char do |char|
    if char =~ /[a-z]/
      ascii = char.ord
      ascii += shift
      if ascii > 122
        ascii -= 26
        result.push[ascii.chr]
      else
        result.push[ascii.chr]
      end
    elsif char =~ /[A-Z]/
       ascii = char.ord
      ascii += shift
      if ascii > 90
        ascii -= 26
        result.push[ascii.chr]
      else
        result.push[ascii.chr]
      end
    else
      result.push[char]
    end
  end
  puts result
end

caeser_cipher("hello", 2)
