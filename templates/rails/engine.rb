$generator = self

require_relative '../utils'
require_relative '../info/project'
require_relative '../info/user'

def commit_message = @commit_message ||= <<~MARKDOWN
	Framework: generated a new Rails engine

	* Ruby  #{ ruby_version}+
	* Rails #{rails_version}+
MARKDOWN

apply 'rails/common.rb'
apply 'rails/common/rbs.rb'
apply 'gem/spec.rb'
apply 'gem/changelog.rb'

append_file '.gitignore', <<~IGNORE
	/Gemfile.lock
IGNORE

commit
