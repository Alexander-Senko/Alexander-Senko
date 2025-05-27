apply 'gem/rubocop.rb'

gem_for :development, 'rubocop-rails', require: false

insert_into_file '.rubocop.yml', <<~YAML, after: %r'^  - \S+/\.rubocop\.yml\n'
	\  - https://github.com/Alexander-Senko/Alexander-Senko/raw/refs/heads/main/.rubocop-rails.yml
YAML

if %w[ rspec rspec-rails ].any? { gem? it }
	gem_for :development, 'rubocop-rspec_rails', require: false

	insert_into_file '.rubocop.yml', <<~YAML, after: %r'^  - \S+/\.rubocop\.yml\n'
		\  - https://github.com/Alexander-Senko/Alexander-Senko/raw/refs/heads/main/.rubocop-rspec.yml
	YAML

	insert_into_file '.rubocop.yml', <<~YAML, after: %r'^  - \S+/\.rubocop.*\.yml\n\n'
		plugins:
		  - rubocop-rspec_rails
		
	YAML
end

comment_lines 'Gemfile',      /omakase/
comment_lines '.rubocop.yml', /omakase/
