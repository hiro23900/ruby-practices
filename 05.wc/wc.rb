#!/usr/bin/env ruby
# frozen_string_literal: true

require 'optparse'
require 'debug'

def main
  options = ARGV.getopts('lwc')
  options = options.transform_values(&:!) if options.values.none?
  input_data = $stdin.read if ARGV.empty?
  input_data = File.read(ARGV[0]) if ARGV.size == 1
  files = ARGV if ARGV.size >= 2
  ARGV.size <= 1 ? display_one_data(options, input_data) : display_multiple_data(options, files)
end

def display_one_data(options, input_data)
  lines = options['l'] == true ? input_data.lines.size.to_s.rjust(7, ' ') : ''
  words = options['w'] == true ? input_data.split.size.to_s.rjust(8, ' ') : ''
  bytes = options['c'] == true ? input_data.bytesize.to_s.rjust(8, ' ') : ''
  puts lines + words + bytes
end

def display_multiple_data(options, files)
  longest_line_size = files.map { |file| File.read(file).lines.size }.max.to_s.length.clamp(2, nil)
  longest_word_size = files.map { |file| File.read(file).split.size }.max.to_s.length.clamp(2, nil)
  longest_byte_size = files.map { |file| File.read(file).bytesize }.max.to_s.length.clamp(2, nil)
  lines_sum = words_sum = bytes_sum = 0
  files.map do |file|
    lines = File.read(file).lines.size.to_s.rjust(longest_line_size, ' ') if options['l']
    words = File.read(file).split.size.to_s.rjust(longest_word_size, ' ') if options['w']
    bytes = File.read(file).bytesize.to_s.rjust(longest_byte_size, ' ') if options['c']
    lines_sum += lines.to_i
    words_sum += words.to_i
    bytes_sum += bytes.to_i
    puts " #{[lines, words, bytes, file].compact.join(' ')}"
  end
  raw_key_sum = [lines_sum, words_sum, bytes_sum]
  longest_key_size = [longest_line_size, longest_word_size, longest_byte_size]
  format_total_line(raw_key_sum, longest_key_size)
end

def format_total_line(raw_key_sum, longest_key_size)
  key_sum_without_zero = raw_key_sum.map do |key_sum|
    key_sum = nil if key_sum.zero?
    key_sum
  end
  puts " #{[key_sum_without_zero[0].to_s.rjust(longest_key_size[0], ' '),
            key_sum_without_zero[1].to_s.rjust(longest_key_size[1], ' '),
            key_sum_without_zero[2].to_s.rjust(longest_key_size[2], ' '),
            '合計'].compact.join(' ')}"
end

main
