# frozen_string_literal: true

# Run from the repo root: ruby -Ilib -Ifwd/rack-openid2/lib fwd/rack-openid2/test/smoke_test.rb
require "minitest/autorun"
require "rack-openid2"

class RackOpenid2SmokeTest < Minitest::Test
  def test_require_loads_canonical_gem
    assert defined?(Rack::OpenID)
    assert_equal "2.1.0", Rack::OpenID::VERSION
  end

  def test_gemspec_depends_on_canonical_gem
    spec = Gem::Specification.load(File.expand_path("../rack-openid2.gemspec", __dir__))
    dep = spec.runtime_dependencies.find { |d| d.name == "rack-openid" }

    assert dep
    assert dep.requirement.satisfied_by?(Gem::Version.new(Rack::OpenID::VERSION))
    assert_equal ["rack-openid"], spec.runtime_dependencies.map(&:name)
  end

  def test_ships_no_paths_owned_by_canonical_gem
    spec = Gem::Specification.load(File.expand_path("../rack-openid2.gemspec", __dir__))
    root = File.expand_path("../../..", __dir__)

    overlap = spec.files.grep(%r{\Alib/}).select { |path| File.exist?(File.join(root, path)) }

    assert_empty overlap
  end
end
