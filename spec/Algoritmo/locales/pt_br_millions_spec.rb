require 'spec_helper'

RSpec.describe Locales::PtBr do
  describe '#to_words for millions' do
    context 'when number is exactly 1 million' do
      it 'converts 1000000' do
        converter = Locales::PtBr.new(1000000)
        expect(converter.to_words).to eq('um milhão')
      end
    end

    context 'when number is between 1000001-1999999' do
      it 'converts 1000001' do
        converter = Locales::PtBr.new(1000001)
        expect(converter.to_words).to eq('um milhão e um')
      end

      it 'converts 1234567' do
        converter = Locales::PtBr.new(1234567)
        expect(converter.to_words).to eq('um milhão e duzentos e trinta e quatro mil e quinhentos e sessenta e sete')
      end

      it 'converts 1999999' do
        converter = Locales::PtBr.new(1999999)
        expect(converter.to_words).to eq('um milhão e novecentos e noventa e nove mil e novecentos e noventa e nove')
      end
    end

    context 'when number is between 2000000-9999999' do
      it 'converts 2000000' do
        converter = Locales::PtBr.new(2000000)
        expect(converter.to_words).to eq('dois milhões')
      end

      it 'converts 5678901' do
        converter = Locales::PtBr.new(5678901)
        expect(converter.to_words).to eq('cinco milhões e seiscentos e setenta e oito mil e novecentos e um')
      end

      it 'converts 9999999' do
        converter = Locales::PtBr.new(9999999)
        expect(converter.to_words).to eq('nove milhões e novecentos e noventa e nove mil e novecentos e noventa e nove')
      end
    end

    context 'when number is between 10000000-99999999' do
      it 'converts 10000000' do
        converter = Locales::PtBr.new(10000000)
        expect(converter.to_words).to eq('dez milhões')
      end

      it 'converts 12345678' do
        converter = Locales::PtBr.new(12345678)
        expect(converter.to_words).to eq('doze milhões e trezentos e quarenta e cinco mil e seiscentos e setenta e oito')
      end

      it 'converts 99999999' do
        converter = Locales::PtBr.new(99999999)
        expect(converter.to_words).to eq('noventa e nove milhões e novecentos e noventa e nove mil e novecentos e noventa e nove')
      end
    end

    context 'when number is between 100000000-999999999' do
      it 'converts 100000000' do
        converter = Locales::PtBr.new(100000000)
        expect(converter.to_words).to eq('cem milhões')
      end

      it 'converts 123456789' do
        converter = Locales::PtBr.new(123456789)
        expect(converter.to_words).to eq('cento e vinte e três milhões e quatrocentos e cinquenta e seis mil e setecentos e oitenta e nove')
      end

      it 'converts 999999999' do
        converter = Locales::PtBr.new(999999999)
        expect(converter.to_words).to eq('novecentos e noventa e nove milhões e novecentos e noventa e nove mil e novecentos e noventa e nove')
      end
    end
  end
end