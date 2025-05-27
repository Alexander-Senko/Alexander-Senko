$generator = self

require_relative '../utils'
require_relative '../info/project'

def commit_message = @commit_message ||= <<~MARKDOWN
	Framework: generated a new Rails application

	* Ruby  #{ ruby_version}+
	* Rails #{rails_version}+
MARKDOWN

apply 'rails/common.rb'

gsub_file 'Gemfile', /^(ruby\s+).+$/, %(\\1">= #{ruby_version}")

commit
