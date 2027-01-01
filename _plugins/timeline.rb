#!/usr/bin/env ruby
#
# Support for {% include timeline.html %}: fails the build on mistakes that
# would otherwise silently produce a broken timeline. See docs/timelines.md

module Timeline
  MONTH = '(0[1-9]|1[0-2])'
  DAY = '(0[1-9]|[12]\d|3[01])'
  TIME = '([01]\d|2[0-3])[0-5]\d'

  # The start each entry's filename needs, for each precision
  FORMATS = {
    'year' => ['YYYY', /\A\d{4}(-|\.)/],
    'day' => ['YYYY-MM-DD', /\A\d{4}-#{MONTH}-#{DAY}(-|\.)/],
    'minute' => ['YYYY-MM-DD-HHMM', /\A\d{4}-#{MONTH}-#{DAY}-#{TIME}(-|\.)/]
  }.freeze

  # Timelines are filed by year and month, like posts
  FOLDER = %r{\A_timelines/\d{4}/#{MONTH}/[^/]+\z}

  def self.fail!(message)
    raise Jekyll::Errors::FatalException, "Timeline: #{message}"
  end

  # Jekyll treats Markdown without front matter as a static file, not an entry
  def self.check_front_matter(site)
    files = site.collections['timelines']&.files || []
    skipped = files.find { |file| %w[.md .markdown].include?(file.extname.downcase) }
    return unless skipped

    fail!("#{skipped.relative_path} needs front matter: start it with two '---' lines")
  end

  def self.validate(site)
    check_front_matter(site)
    docs = site.collections['timelines']&.docs || []

    docs.group_by { |doc| File.dirname(doc.relative_path) }.each do |folder, files|
      fail!("#{folder}: timelines must be in _timelines/YYYY/MM/name/") unless folder.match?(FOLDER)

      index, entries = files.partition { |doc| File.basename(doc.relative_path) == 'index.md' }
      fail!("#{folder} has no index.md") if index.empty?

      precision = index.first.data['precision'] || 'day'
      format, pattern = FORMATS[precision]
      fail!("#{folder}/index.md: precision must be year, day or minute") unless pattern

      order = index.first.data['order'] || 'oldest'
      fail!("#{folder}/index.md: order must be oldest or newest") unless %w[oldest newest].include?(order)

      entries.each do |entry|
        next if File.basename(entry.relative_path).match?(pattern)

        fail!("#{entry.relative_path}: with precision '#{precision}' the filename must start with #{format}")
      end
    end
  end

  module Filters
    # Runs Liquid tags such as {% post_url %} inside an entry
    def liquify(input)
      @context.stack { Liquid::Template.parse(input).render!(@context) }
    end

    def timeline_check(name)
      docs = @context.registers[:site].collections['timelines']&.docs || []
      return name if docs.any? { |doc| File.dirname(doc.relative_path) == "_timelines/#{name}" }

      Timeline.fail!("no timeline called '#{name}' in _timelines/")
    end
  end
end

Liquid::Template.register_filter(Timeline::Filters)

Jekyll::Hooks.register :site, :post_read do |site|
  Timeline.validate(site)
end
