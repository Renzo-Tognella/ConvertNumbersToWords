require_relative 'convert/number_to_words'

class Main
  def self.run
    puts "Digite um número:"
    number = gets.chomp

    number_to_words = NumberToWords.convert(number.to_i)
    puts number_to_words
  end
end

Main.run