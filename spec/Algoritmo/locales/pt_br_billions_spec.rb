require 'spec_helper'

RSpec.describe Locales::PtBr do
  describe '#to_words for billions' do
    context 'when number is exactly 1 billion' do
      it 'converts 1000000000' do
        converter = Locales::PtBr.new(1000000000)
        expect(converter.to_words).to eq('um bilhão')
      end
    end

    context 'when number is between 1000000001-1999999999' do
      it 'converts 1000000001' do
        converter = Locales::PtBr.new(1000000001)
        expect(converter.to_words).to eq('um bilhão e um')
      end

      it 'converts 1234567890' do
        converter = Locales::PtBr.new(1234567890)
        expect(converter.to_words).to eq('um bilhão e duzentos e trinta e quatro milhões e quinhentos e sessenta e sete mil e oitocentos e noventa')
      end

      it 'converts 1999999999' do
        converter = Locales::PtBr.new(1999999999)
        expect(converter.to_words).to eq('um bilhão e novecentos e noventa e nove milhões e novecentos e noventa e nove mil e novecentos e noventa e nove')
      end
    end

    context 'when number is between 2000000000-9999999999' do
      it 'converts 2000000000' do
        converter = Locales::PtBr.new(2000000000)
        expect(converter.to_words).to eq('dois bilhões')
      end

      it 'converts 5678901234' do
        converter = Locales::PtBr.new(5678901234)
        expect(converter.to_words).to eq('cinco bilhões e seiscentos e setenta e oito milhões e novecentos e um mil e duzentos e trinta e quatro')
      end

      it 'converts 9999999999' do
        converter = Locales::PtBr.new(9999999999)
        expect(converter.to_words).to eq('nove bilhões e novecentos e noventa e nove milhões e novecentos e noventa e nove mil e novecentos e noventa e nove')
      end
    end

    context 'when number is between 10000000000-99999999999' do
      it 'converts 10000000000' do
        converter = Locales::PtBr.new(10000000000)
        expect(converter.to_words).to eq('dez bilhões')
      end

      it 'converts 12345678901' do
        converter = Locales::PtBr.new(12345678901)
        expect(converter.to_words).to eq('doze bilhões e trezentos e quarenta e cinco milhões e seiscentos e setenta e oito mil e novecentos e um')
      end

      it 'converts 99999999999' do
        converter = Locales::PtBr.new(99999999999)
        expect(converter.to_words).to eq('noventa e nove bilhões e novecentos e noventa e nove milhões e novecentos e noventa e nove mil e novecentos e noventa e nove')
      end
    end

    context 'when number is between 100000000000-999999999999' do
      it 'converts 100000000000' do
        converter = Locales::PtBr.new(100000000000)
        expect(converter.to_words).to eq('cem bilhões')
      end

      it 'converts 123456789012' do
        converter = Locales::PtBr.new(123456789012)
        expect(converter.to_words).to eq('cento e vinte e três bilhões e quatrocentos e cinquenta e seis milhões e setecentos e oitenta e nove mil e doze')
      end

      it 'converts 999999999999' do
        converter = Locales::PtBr.new(999999999999)
        expect(converter.to_words).to eq('novecentos e noventa e nove bilhões e novecentos e noventa e nove milhões e novecentos e noventa e nove mil e novecentos e noventa e nove')
      end
    end
  end
end