Gem::Specification.new do |spec|
  spec.name          = "socialmediascraper"
  spec.version       = "1.0.1"
  spec.authors       = ["Social Media Scraper"]
  spec.email         = ["support@socialmediascraper.org"]
  spec.summary       = "Official zero-dependency Ruby SDK for Social Media Scraper (socialmediascraper.org)"
  spec.description   = "Zero-dependency Ruby client for Social Media Scraper (https://socialmediascraper.org/) — 197 live public social media data operations across 25 platforms."
  spec.homepage      = "https://socialmediascraper.org/"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.6.0"
  spec.metadata = {
    "homepage_uri"      => "https://socialmediascraper.org/",
    "documentation_uri" => "https://socialmediascraper.org/apis/",
    "source_code_uri"   => "https://github.com/socialmediascraper-org/socialmediascraper-ruby",
    "bug_tracker_uri"   => "https://github.com/socialmediascraper-org/socialmediascraper-ruby/issues"
  }
  spec.files         = Dir["lib/**/*.rb", "README.md", "LICENSE"]
  spec.require_paths = ["lib"]
end
