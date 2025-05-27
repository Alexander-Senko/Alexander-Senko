commit_message << <<~MARKDOWN
	\  * method specs
MARKDOWN

gem_for :test, 'magic-support' do
	append_file '.rspec', <<~CONFIG
		--require rspec/method
	CONFIG
end
