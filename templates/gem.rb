$generator = self

require_relative 'utils'
require_relative 'info/project'
require_relative 'info/user'

def commit_message = @commit_message ||= <<~MARKDOWN
	Framework: generated a new gem

	* Ruby #{ruby_version}+
MARKDOWN

apply 'gem/spec.rb'
apply 'gem/ci.rb'

commit_message << <<~MARKDOWN

	## Tests

MARKDOWN

apply 'gem/rspec.rb'
apply 'gem/rspec/its.rb'
apply 'gem/rspec/method.rb'
apply 'gem/simplecov.rb'

commit_message << <<~MARKDOWN

	## Code analysis

MARKDOWN

apply 'gem/rubocop.rb'
apply 'gem/brakeman.rb'
apply 'gem/qlty.rb'

apply 'gem/bundle.rb'

apply 'ide.rb'

commit
