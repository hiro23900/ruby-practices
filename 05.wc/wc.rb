#!/usr/bin/env ruby
# frozen_string_literal: true

require 'optparse'
require 'debug'

def main
  options = ARGV.getopts('lwc')
  input_data = $stdin.read if ARGV.empty?
  input_data = File.read(ARGV[0]) if ARGV.size == 1
  input_data = ARGV if ARGV.size >= 2
  ARGV.size <= 1 ? display_one_data(options, input_data) : display_multiple_data(options, input_data)
end

def display_one_data(options, input_data)
  options = options.transform_values(&:!) if options.values.none?
  lines = options['l'] == true ? input_data.lines.size.to_s.rjust(7, ' ') : ''
  words = options['w'] == true ? input_data.split.size.to_s.rjust(8, ' ') : ''
  bytes = options['c'] == true ? input_data.bytesize.to_s.rjust(8, ' ') : ''
  puts lines + words + bytes
end

def display_multiple_data(options, input_data)
  puts options
  puts input_data
end

main
