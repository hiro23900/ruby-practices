#!/usr/bin/env ruby
# frozen_string_literal: true

require 'optparse'

def main
  options = ARGV.getopts('lwc')
  puts "ARGVは #{ARGV} です。"
  puts "optionsは #{options} です。"
end

main
