Gem::Specification.new do |spec|
  spec.name        = "studio_game"
  spec.version     = "1.0.0"
  spec.author      = "Vi"
  spec.email       = "INSERT YOUR EMAIL HERE"
  spec.summary     = "INSERT SUMMARY HERE"
  spec.homepage    = "https://github.com/virginiabd/ruby-pragmatic-studio"
  spec.license     = "MIT"

  spec.files       = Dir["{bin,lib}/**/*"] + %w[LICENSE.txt README.md]
  spec.executables = ["studio_game"]

  spec.required_ruby_version = ">= 3.2.0"
end
