require 'spec_helper'

RSpec.describe Locales::PtBr do
  describe '#to_words for thousands' do
    context 'when number is exactly 1000' do
      it 'converts 1000' do
        converter = Locales::PtBr.new(1000)
        expect(converter.to_words).to eq('mil')
      end
    end

    context 'when number is between 1001-1999' do
      it 'converts 1001' do
        converter = Locales::PtBr.new(1001)
        expect(converter.to_words).to eq('mil e um')
      end

      it 'converts 1234' do
        converter = Locales::PtBr.new(1234)
        expect(converter.to_words).to eq('mil e duzentos e trinta e quatro')
      end

      it 'converts 1999' do
        converter = Locales::PtBr.new(1999)
        expect(converter.to_words).to eq('mil e novecentos e noventa e nove')
      end
    end

    context 'when number is between 2000-9999' do
      it 'converts 2000' do
        converter = Locales::PtBr.new(2000)
        expect(converter.to_words).to eq('dois mil')
      end

      it 'converts 5678' do
        converter = Locales::PtBr.new(5678)
        expect(converter.to_words).to eq('cinco mil e seiscentos e setenta e oito')
      end

      it 'converts 9999' do
        converter = Locales::PtBr.new(9999)
        expect(converter.to_words).to eq('nove mil e novecentos e noventa e nove')
      end
    end

    context 'when number is between 10000-99999' do
      it 'converts 10000' do
        converter = Locales::PtBr.new(10000)
        expect(converter.to_words).to eq('dez mil')
      end

      it 'converts 12345' do
        converter = Locales::PtBr.new(12345)
        expect(converter.to_words).to eq('doze mil e trezentos e quarenta e cinco')
      end

      it 'converts 99999' do
        converter = Locales::PtBr.new(99999)
        expect(converter.to_words).to eq('noventa e nove mil e novecentos e noventa e nove')
      end
    end

    context 'when number is between 100000-999999' do
      it 'converts 100000' do
        converter = Locales::PtBr.new(100000)
        expect(converter.to_words).to eq('cem mil')
      end

      it 'converts 123456' do
        converter = Locales::PtBr.new(123456)
        expect(converter.to_words).to eq('cento e vinte e três mil e quatrocentos e cinquenta e seis')
      end

      it 'converts 999999' do
        converter = Locales::PtBr.new(999999)
        expect(converter.to_words).to eq('novecentos e noventa e nove mil e novecentos e noventa e nove')
      end
    end
  end
end