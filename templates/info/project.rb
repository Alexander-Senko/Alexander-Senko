# frozen_string_literal: true

require_relative 'framework'

def namespace = name.camelize

def lib_path = "lib/#{namespace.underscore}"

def lib_file(file) = Pathname(lib_path).join(file)
		.tap { yield it if block_given? }

def gemspec = "#{name}.gemspec"

def ci_config = Pathname('.github/workflows/ci.yml')
		.tap { yield it if block_given? }
