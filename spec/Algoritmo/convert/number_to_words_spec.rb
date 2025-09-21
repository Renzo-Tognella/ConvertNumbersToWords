require 'spec_helper'

RSpec.describe NumberToWords do
  describe '#initialize' do
    it 'creates instance with number' do
      converter = NumberToWords.new(42)
      expect(converter).to be_a(NumberToWords)
    end

    it 'accepts locale parameter' do
      converter = NumberToWords.new(42, locale: Locales::PtBr)
      expect(converter).to be_a(NumberToWords)
    end
  end

  describe '#to_words' do
    context 'when number is not an integer' do
      it 'raises ArgumentError for string' do
        converter = NumberToWords.new("42")
        expect { converter.to_words }.to raise_error(ArgumentError, "Number must be an Integer")
      end

      it 'raises ArgumentError for float' do
        converter = NumberToWords.new(42.5)
        expect { converter.to_words }.to raise_error(ArgumentError, "Number must be an Integer")
      end
    end

    context 'when number is valid integer' do
      it 'converts zero' do
        converter = NumberToWords.new(0)
        expect(converter.to_words).to eq('zero')
      end

      it 'converts single digit' do
        converter = NumberToWords.new(5)
        expect(converter.to_words).to eq('cinco')
      end

      it 'converts two digits' do
        converter = NumberToWords.new(42)
        expect(converter.to_words).to eq('quarenta e dois')
      end

      it 'converts three digits' do
        converter = NumberToWords.new(123)
        expect(converter.to_words).to eq('cento e vinte e três')
      end
    end
  end
end