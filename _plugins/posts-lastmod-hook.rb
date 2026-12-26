#!/usr/bin/env ruby
#
# Check for changed posts

Jekyll::Hooks.register :posts, :post_init do |post|

  lastmod_date = `git log --follow --diff-filter=M -1 --pretty="%ad" --date=iso -- "#{ post.path }"`

  post.data['last_modified_at'] = lastmod_date unless lastmod_date.empty?

end
