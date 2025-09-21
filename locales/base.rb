module Locales
  class Base
    def initialize(number)
      @number = number
    end

    def to_words
      raise NotImplementedError, "Subclasses must implement the 'to_words' method."
    end
  end
end