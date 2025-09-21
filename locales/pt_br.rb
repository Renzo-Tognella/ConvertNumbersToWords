require_relative 'base'
module Locales
  class PtBr < Base
    UNIDADES = ["", "um", "dois", "três", "quatro", "cinco", "seis", "sete", "oito", "nove"].freeze
    DEZENAS_ESPECIAIS = ["dez", "onze", "doze", "treze", "quatorze", "quinze", "dezesseis", "dezessete", "dezoito", "dezenove"].freeze
    DEZENAS = ["", "", "vinte", "trinta", "quarenta", "cinquenta", "sessenta", "setenta", "oitenta", "noventa"].freeze
    CENTENAS = ["", "cento", "duzentos", "trezentos", "quatrocentos", "quinhentos", "seiscentos", "setecentos", "oitocentos", "novecentos"].freeze
    CLASSES = ["", "mil", "milhão", "bilhão"].freeze

    def to_words
      return "zero" if @number == 0

      convert_to_words
    end

    private

    def convert_to_words
      case @number.to_s.length
      when 1..3
        process_units_and_hundreds(@number)
      when 4..6
        process_thousands(@number)
      when 7..9
        process_millions(@number)
      when 10..12
        process_billions(@number)
      else
        "Número fora do intervalo suportado."
      end
    end

    def process_units_and_hundreds(number)
      if number < 10
        UNIDADES[number]
      elsif number < 20
        DEZENAS_ESPECIAIS[number_on_pos(number, 1)]
      elsif number < 100
        "#{DEZENAS[number_on_pos(number, 0)]}" + (number_on_pos(number, 1) == 0 ? '' : " e #{UNIDADES[number_on_pos(number, 1)]}")
      else
        hundreds(number)
      end
    end

    def number_on_pos(number, pos)
      number.to_s[pos].to_i
    end

    def hundreds(number)
      if number == 100
        return "cem"
      end

      remainder = number % 100
      hundred = "#{CENTENAS[number_on_pos(number, 0)]}" 
      "#{hundred}" + (remainder == 0 ? '' : " e #{process_units_and_hundreds(remainder)}")
    end

    def process_thousands(number)
      if number == 1000
        return "mil"
      end

      thousands_part = number / 1000
      remainder = number % 1000

      if thousands_part == 1
        thousands_words = "mil"
      else
        thousands_words = "#{process_units_and_hundreds(thousands_part)} mil"
      end

      if remainder == 0
        thousands_words
      else
        "#{thousands_words} e #{process_units_and_hundreds(remainder)}"
      end
    end

    def process_millions(number)
      if number == 1000000
        return "um milhão"
      end

      millions_part = number / 1000000
      remainder = number % 1000000

      if millions_part == 1
        millions_words = "um milhão"
      else
        millions_words = "#{process_units_and_hundreds(millions_part)} milhões"
      end

      if remainder == 0
        millions_words
      elsif remainder < 1000
        "#{millions_words} e #{process_units_and_hundreds(remainder)}"
      else
        "#{millions_words} e #{process_thousands(remainder)}"
      end
    end

    def process_billions(number)
      if number == 1000000000
        return "um bilhão"
      end

      billions_part = number / 1000000000
      remainder = number % 1000000000

      if billions_part == 1
        billions_words = "um bilhão"
      else
        billions_words = "#{process_units_and_hundreds(billions_part)} bilhões"
      end

      if remainder == 0
        billions_words
      elsif remainder < 1000
        "#{billions_words} e #{process_units_and_hundreds(remainder)}"
      elsif remainder < 1000000
        "#{billions_words} e #{process_thousands(remainder)}"
      else
        "#{billions_words} e #{process_millions(remainder)}"
      end
    end
  end
end