require_relative '../locales/pt_br'

class NumberToWords
  def initialize(number, locale: Locales::PtBr)
    @number = number
    @strategy = locale.new(number)
  end

  def to_words
    if @number.is_a?(Integer)
      @strategy.to_words
    else
      raise ArgumentError, "Number must be an Integer" 
    end
  end

  def self.convert(number, locale: Locales::PtBr)
    new(number, locale: locale).to_words
  end
end
