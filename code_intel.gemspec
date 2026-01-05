require_relative "lib/code_intel/version"

Gem::Specification.new do |spec|
  spec.name        = "code_intel"
  spec.version     = CodeIntel::VERSION
  spec.authors     = [ "Satya" ]
  spec.email       = [ "swaroopsatya36@gmail.com" ]
  spec.homepage    = "https://github.com/som-matrix/code_intel"
  spec.summary     = "Summary of CodeIntel."
  spec.description = "Description of CodeIntel."
  spec.license     = "MIT"

  # Prevent pushing this gem to RubyGems.org. To allow pushes either set the "allowed_push_host"
  # to allow pushing to a single host or delete this section to allow pushing to any host.
  spec.metadata["allowed_push_host"] = "TODO: Set to 'http://mygemserver.com'"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/som-matrix/code_intel"
  spec.metadata["changelog_uri"] = "https://github.com/som-matrix/code_intel"

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["{app,config,db,lib}/**/*", "MIT-LICENSE", "Rakefile", "README.md"]
  end

  spec.add_dependency "rails", ">= 7.1.5.2"
  spec.add_dependency "tailwindcss-rails"
  spec.add_dependency "ruby-openai", "~> 8.3"
end
