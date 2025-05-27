# frozen_string_literal: true

def ruby_version = ruby_versions.first

def ruby_versions
	require 'open-uri'
	require 'json'

	URI.open('https://endoflife.date/api/v1/products/ruby', &:read)
			.then { JSON it }
			.dig('result', 'releases')
			.select { it['isEol'] == false }
			.map { it['name'] }
			.reverse
end
