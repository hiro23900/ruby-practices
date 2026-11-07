#!/usr/bin/env ruby
# frozen_string_literal: true

require 'optparse'

def main
  options = ARGV.getopts('lwc')
  display_one_data(options) if ARGV.empty?
end

def display_one_data(options)
  puts options
  puts 'display_one_data'
end

main
