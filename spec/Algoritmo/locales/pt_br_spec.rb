require 'spec_helper'

RSpec.describe Locales::PtBr do
  describe '#to_words' do
    context 'when number is zero' do
      it 'returns zero' do
        converter = Locales::PtBr.new(0)
        expect(converter.to_words).to eq('zero')
      end
    end

    context 'when number is single digit' do
      it 'converts 1' do
        converter = Locales::PtBr.new(1)
        expect(converter.to_words).to eq('um')
      end

      it 'converts 5' do
        converter = Locales::PtBr.new(5)
        expect(converter.to_words).to eq('cinco')
      end

      it 'converts 9' do
        converter = Locales::PtBr.new(9)
        expect(converter.to_words).to eq('nove')
      end
    end

    context 'when number is between 10-19' do
      it 'converts 10' do
        converter = Locales::PtBr.new(10)
        expect(converter.to_words).to eq('dez')
      end

      it 'converts 15' do
        converter = Locales::PtBr.new(15)
        expect(converter.to_words).to eq('quinze')
      end

      it 'converts 19' do
        converter = Locales::PtBr.new(19)
        expect(converter.to_words).to eq('dezenove')
      end
    end

    context 'when number is between 20-99' do
      it 'converts 20' do
        converter = Locales::PtBr.new(20)
        expect(converter.to_words).to eq('vinte')
      end

      it 'converts 25' do
        converter = Locales::PtBr.new(25)
        expect(converter.to_words).to eq('vinte e cinco')
      end

      it 'converts 42' do
        converter = Locales::PtBr.new(42)
        expect(converter.to_words).to eq('quarenta e dois')
      end

      it 'converts 99' do
        converter = Locales::PtBr.new(99)
        expect(converter.to_words).to eq('noventa e nove')
      end
    end

    context 'when number is exactly 100' do
      it 'converts 100' do
        converter = Locales::PtBr.new(100)
        expect(converter.to_words).to eq('cem')
      end
    end

    context 'when number is between 101-999' do
      it 'converts 101' do
        converter = Locales::PtBr.new(101)
        expect(converter.to_words).to eq('cento e um')
      end

      it 'converts 123' do
        converter = Locales::PtBr.new(123)
        expect(converter.to_words).to eq('cento e vinte e três')
      end

      it 'converts 200' do
        converter = Locales::PtBr.new(200)
        expect(converter.to_words).to eq('duzentos')
      end

      it 'converts 345' do
        converter = Locales::PtBr.new(345)
        expect(converter.to_words).to eq('trezentos e quarenta e cinco')
      end

      it 'converts 999' do
        converter = Locales::PtBr.new(999)
        expect(converter.to_words).to eq('novecentos e noventa e nove')
      end
    end
  end
end