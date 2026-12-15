# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_executivecompensation"
  spec.version       = "1.2.8"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Executive Compensation API - Ruby Client"
  spec.description   = "Executive Compensation returns the pay-versus-performance table US companies file in their proxy statements: CEO total compensation from the Summary Compensation Table, compensation actually paid, the average for the other named executive officers, and total shareholder return against the peer group, per fiscal year from 2020. Look up by stock ticker or SEC CIK."
  spec.homepage      = "https://apiverve.com/marketplace/executivecompensation?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/executivecompensation-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/executivecompensation"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
