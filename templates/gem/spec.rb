if user_name
	gsub_file gemspec, /(spec\.authors\s*=\s*).+$/, <<~RUBY.gsub(/^/, '\\\1')
		[ "#{user_name}" ]
	RUBY
end

if user_email
	gsub_file gemspec, /(spec\.email\s*=\s*).+$/, <<~RUBY.gsub(/^/, '\\\1')
		[ "#{user_email}" ]
	RUBY
end

if github_username
	gsub_file gemspec, /(spec\.homepage\s*=\s*).+$/, <<~RUBY.gsub(/^/, '\\\1')
		"https://github.com/#{github_username}/\#{spec.name}"
	RUBY

	gsub_file gemspec, /(spec\.metadata\["source_code_uri"\]\s*=\s*).+$/, <<~RUBY.gsub(/^/, '\\\1')
		spec.homepage
	RUBY
end

gsub_file gemspec, /(spec\.metadata\["changelog_uri"\]\s*=\s*).+$/, <<~RUBY.gsub(/^/, '\\\1')
	"\#{spec.metadata["source_code_uri"]}/blob/v\#{spec.version}/CHANGELOG.md"
RUBY

gsub_file gemspec, /^\s*gemspec\s*=.+$/, ''
gsub_file gemspec, /^(\s*)(ls.readlines.+)reject do.+end/m, <<~RUBY.sub(/\A/, '\\\2').gsub(/^/, '\\\1')
	select do
	  it in %r'^(lib|sig)/' | /\.(md|txt)$/ | 'Rakefile'
	end
RUBY

if match_file gemspec, /spec\.add_dependency/
	insert_into_file gemspec, <<-RUBY, before: /^  spec\.add_dependency/
		\  spec.required_ruby_version = ">= #{ruby_version}"

	RUBY
else
	insert_into_file gemspec, <<-RUBY, before: /^end/
		\  spec.required_ruby_version = ">= #{ruby_version}"
	RUBY
end

comment_lines gemspec, /allowed_push_host/
