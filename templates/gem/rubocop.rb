commit_message << <<~MARKDOWN
	* RuboCop
MARKDOWN

gem_for :development, 'rubocop', require: false

prepend_file '.rubocop.yml', <<~YAML
	inherit_from:
	  - https://github.com/Alexander-Senko/Alexander-Senko/raw/refs/heads/main/.rubocop.yml

YAML

if %w[ rspec rspec-rails ].any? { gem? it }
	gem_for :development, 'rubocop-rspec', require: false

	insert_into_file '.rubocop.yml', <<~YAML, after: %r'^  - \S+/\.rubocop\.yml\n'
		\  - https://github.com/Alexander-Senko/Alexander-Senko/raw/refs/heads/main/.rubocop-rspec.yml
	YAML
end

append_file '.gitignore', <<~IGNORE
	/.rubocop-*
IGNORE
