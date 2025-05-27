# frozen_string_literal: true

def user_name  = `git config user.name`
		.strip
		.presence
def user_email = `git config user.email`
		.strip
		.presence

def github_username
	require 'bundler'

	Bundler.settings['gem.github_username']
			.presence
end
