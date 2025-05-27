ci_config do |file|
	get 'https://raw.githubusercontent.com/actions/starter-workflows/main/ci/ruby.yml', file unless
			file.exist?

	# Setup Ruby
	uncomment_lines file, %r'uses: ruby/setup-ruby@v\d+'
	gsub_file       file, %r'^\s*uses: ruby/setup-ruby@\h+.*$', ''
	gsub_file       file, /^(\s*)ruby-version: \[.*\]/, <<~YAML.gsub(/^/, '\\\1')
		ruby-version:
		  - head
		  - #{ruby_versions * "\n  - "}
	YAML
end

# Badge
insert_into_file 'README.md', <<~MARKDOWN, after: /^# .+\n+/
	![GitHub Actions Workflow Status](
		https://img.shields.io/github/actions/workflow/status/#{github_username}/#{name}/#{ci_config.basename}
	)

MARKDOWN
