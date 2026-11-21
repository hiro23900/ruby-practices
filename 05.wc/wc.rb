#!/usr/bin/env ruby
# frozen_string_literal: true

require 'optparse'
require 'debug'

def main
  options = ARGV.getopts('lwc')
  options = options.transform_values(&:!) if options.values.none?
  input_data = $stdin.read if ARGV.empty?
  one_file = ARGV[0]
  input_file = File.read(ARGV[0]) if ARGV.size == 1
  files = ARGV if ARGV.size >= 2
  ARGV.size <= 1 ? display_one_data(options, input_data, input_file, one_file) : display_multiple_data(options, files)
end

def display_one_data(options, input_data, input_file, one_file)
  if input_file.nil?
    if options.values.count(true) == 1
      puts format_counts(options, input_data, [2, 2, 2])
    else
      puts format_counts(options, input_data, [6, 7, 7])
    end
  else
    space = ' ' if options.values.count(true) == 2 && options['l'] == true
    puts "#{space}#{format_counts(options, input_file, [1, 1, 1])} #{one_file}"
  end
end

def format_counts(options, text, widths)
  lines = options['l'] ? text.lines.size.to_s.rjust(widths[0], ' ') : nil
  words = options['w'] ? text.split.size.to_s.rjust(widths[1], ' ') : nil
  bytes = options['c'] ? text.bytesize.to_s.rjust(widths[2], ' ') : nil
  if options == { 'l' => true, 'w' => true, 'c' => true }
    " #{[lines, words, bytes].compact.join(' ')}"
  else
    [lines, words, bytes].compact.join(' ')
  end
end

def display_multiple_data(options, files)
  lines_menbers = files.map { |file| File.read(file).lines.size }
  longest_line_size = [lines_menbers.max, lines_menbers.sum].max.to_s.length.clamp(2, nil) + 1
  words_members = files.map { |file| File.read(file).split.size }
  longest_word_size = [words_members.max, words_members.sum].max.to_s.length.clamp(2, nil)
  bytes_members = files.map { |file| File.read(file).bytesize }
  longest_byte_size = [bytes_members.max, bytes_members.sum].max.to_s.length.clamp(2, nil)
  lines_sum = words_sum = bytes_sum = 0
  files.each do |file|
    lines = File.read(file).lines.size.to_s.rjust(longest_line_size, ' ') if options['l']
    words = File.read(file).split.size.to_s.rjust(longest_word_size, ' ') if options['w']
    bytes = File.read(file).bytesize.to_s.rjust(longest_byte_size, ' ') if options['c']
    lines_sum += lines.to_i
    words_sum += words.to_i
    bytes_sum += bytes.to_i
    puts [lines, words, bytes, file].compact.join(' ')
  end
  raw_key_sum = [lines_sum, words_sum, bytes_sum]
  format_total_line(raw_key_sum, options)
end

def format_total_line(raw_key_sum, options)
  key_sum_without_zero = raw_key_sum.map do |key_sum|
    if key_sum.zero?
      nil
    elsif options['l'] && key_sum == raw_key_sum[0]
      " #{key_sum.to_s.rjust(2, ' ')}"
    else
      key_sum.to_s.rjust(2, ' ')
    end
  end
  key_sum_without_zero << '合計'
  puts key_sum_without_zero.compact.join(' ')
end

main
