#!/usr/bin/env ruby
# frozen_string_literal: true

require 'optparse'

def main
  raw_options = ARGV.getopts('lwc')
  options = {
    l: raw_options['l'],
    w: raw_options['w'],
    c: raw_options['c']
  }
  options = options.transform_values(&:!) if options.values.none?
  case ARGV.size
  when 0
    input_data = $stdin.read
    input_file = nil
    one_file = nil
    display_one_data(options, input_data, input_file, one_file)
  when 1
    one_file = ARGV[0]
    input_file = File.read(ARGV[0])
    display_one_data(options, input_data, input_file, one_file)
  else
    display_multiple_data(options, ARGV)
  end
end

def display_one_data(options, input_data, input_file, one_file)
  puts(
    if input_data
      format_input_data(options, input_data)
    else
      format_input_file(options, input_file, one_file)
    end
  )
end

def format_input_data(options, text)
  counts = {
    l: text.lines.size,
    w: text.split.size,
    c: text.bytesize
  }

  selected_counts = counts.select { |key, _| options[key] }.values

  if options.values.count(true) == 1
    selected_counts.join(' ')
  else
    selected_counts.map { |count| count.to_s.rjust(7, ' ') }.join(' ')
  end
end

def format_input_file(options, input_file, one_file)
  counts = {
    l: input_file.lines.size,
    w: input_file.split.size,
    c: input_file.bytesize
  }
  selected_counts = counts.select { |key, _| options[key] }.values
  max_digit = counts[:c].to_s.length
  if options.values.count(true) == 1
    selected_counts.join(' ') << " #{one_file}"
  else
    selected_counts.map { |count| count.to_s.rjust(max_digit, ' ') }.join(' ') << " #{one_file}"
  end
end

def display_multiple_data(options, files)
  files = ARGV if ARGV.size >= 2                 # 不要かも知れない
  counts = list_counts(files)
  counts_with_sum = make_counts_with_sum(counts)

  selected_counts = counts_with_sum.map do |count|
    count.select { |key, _| options[key] }.values
  end

  max_digit = counts.map { |count| count[:c] }.sum.to_s.length
  formatted_counts = selected_counts.map do |s_count|
    s_count.map { |s_cnt| s_cnt.to_s.rjust(max_digit, ' ') }
  end

  files_with_sum = files << '合計'
  files_attributes = formatted_counts.zip(files_with_sum).map do |count, file|
    count + [file]
  end

  files_attributes.each { |attribute| puts attribute.join(' ') }
end

def list_counts(files)
  files.map do |file|
    input_file = File.read(file)
    {
      l: input_file.lines.size,
      w: input_file.split.size,
      c: input_file.bytesize
    }
  end
end

def make_counts_with_sum(counts)
  sum = {
    l: counts.sum { |count| count[:l] },
    w: counts.sum { |count| count[:w] },
    c: counts.sum { |count| count[:c] }
  }
  counts + [sum]
end

main
