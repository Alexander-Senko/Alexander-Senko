commit_message << <<~MARKDOWN
	* Qlty Cloud (via GitHub Actions)
MARKDOWN

append_file ci_config, <<~YAML.gsub(/^/, '      ')
	- name: Upload coverage to Qlty Cloud
	  if:   ${{ matrix.ruby == 'head' }}
	  uses: qltysh/qlty-action/coverage@v2
	  with:
	    oidc:   true
	    files:  coverage/.resultset.json
	    format: simplecov
YAML

insert_into_file ci_config, <<~YAML.gsub(/^/, '\\\1'), before: /^(\s*)strategy:/
	permissions:
	  id-token: write
YAML

insert_into_file 'README.md', <<~MARKDOWN, after: /^# .+\n+/
[![Maintainability](
	https://qlty.sh/gh/#{github_username}/projects/#{name}/maintainability.svg
)](
	https://qlty.sh/gh/#{github_username}/projects/#{name}
)
[![Code Coverage](
	https://qlty.sh/gh/#{github_username}/projects/#{name}/coverage.svg
)](
	https://qlty.sh/gh/#{github_username}/projects/#{name}
)

MARKDOWN
