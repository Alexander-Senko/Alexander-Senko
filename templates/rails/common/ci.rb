apply 'gem/ci.rb'

append_file 'Gemfile', <<~RUBY
	
	# CI-specific
	
	case rails_version = ENV.fetch("RAILS_VERSION", :default)
	when "head"
	  gem "rails", github: "rails/rails"
	when /^\\d+(?:\\.\\d+)?$/
	  gem "rails", "~> \#{rails_version}.0"
	end
RUBY
