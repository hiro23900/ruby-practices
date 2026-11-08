#!/usr/bin/env ruby
# frozen_string_literal: true

require 'optparse'
require 'debug'

def main
  options = ARGV.getopts('lwc')
  display_one_data(options) if ARGV.empty?
end

def display_one_data(options)
  input_data = $stdin.read
  lines = input_data.lines.size.to_s.rjust(7, ' ')
  words = input_data.split.size.to_s.rjust(8, ' ')
  bytes = input_data.bytesize.to_s.rjust(8, ' ')
  puts lines + words + bytes
end

main
