Gem::Specification.new do |spec|
  spec.name        = "flicks"
  spec.version     = "1.0.0"
  spec.author      = "The Pragmatic Studio"
  spec.email       = "support@pragmaticstudio.com"
  spec.summary     = "A command-line, randomized movie reviwer."
  spec.homepage    = "https://pragmaticstudio.com"
  spec.license     = "MIT"

  spec.files       = Dir["{bin,lib}/**/*"] + %w[LICENSE.txt README.md]
  spec.executables = ["flicks"]

  spec.required_ruby_version = ">= 3.2.0"
end
