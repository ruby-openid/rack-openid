# frozen_string_literal: true

# Thin wrapper gem: rack-openid2 forwards to the canonical rack-openid gem.
# Built from fwd/rack-openid2/ in the rack-openid repository.

Gem::Specification.new do |spec|
  spec.name = "rack-openid2"
  spec.version = "2.1.0"
  spec.authors = ["Peter H. Boling"]
  spec.email = ["floss@galtzo.com"]

  spec.summary = "🚪 Wrapper for rack-openid. Use rack-openid directly."
  spec.description = "rack-openid2 was a fork of rack-openid. The fork has been merged back, " \
    "and rack-openid is canonical again. This gem only depends on rack-openid and " \
    "keeps `require \"rack-openid2\"` working."
  spec.homepage = "https://github.com/ruby-openid/rack-openid"
  spec.licenses = ["MIT"]
  spec.required_ruby_version = ">= 2.7.0"

  # Signing is optional; see the root gemspec for details.
  unless ENV.include?("SKIP_GEM_SIGNING")
    user_cert = File.join(__dir__, "..", "..", "certs", "#{ENV.fetch("GEM_CERT_USER", ENV["USER"])}.pem")
    if File.exist?(user_cert)
      spec.cert_chain = [user_cert]
      if $PROGRAM_NAME.end_with?("gem") && ARGV[0] == "build"
        spec.signing_key = File.join(Gem.user_home, ".ssh", "gem-private_key.pem")
      end
    end
  end

  tree = "#{spec.homepage}/tree/rack-openid2/v#{spec.version}/fwd/rack-openid2"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = tree
  spec.metadata["changelog_uri"] = "#{tree}/CHANGELOG.md"
  spec.metadata["bug_tracker_uri"] = "#{spec.homepage}/issues"
  spec.metadata["canonical_gem"] = "rack-openid"
  spec.metadata["rubygems_mfa_required"] = "true"

  spec.files = %w[
    lib/rack-openid2.rb
    README.md
    CHANGELOG.md
    MIT.md
  ]
  spec.require_paths = ["lib"]

  spec.add_dependency("rack-openid", "~> 2.1")

  unless ENV.include?("RACK_OPENID2_NO_POST_INSTALL_MESSAGE")
    spec.post_install_message = <<~MSG
      rack-openid2 is now only a wrapper around rack-openid, which is canonical again.
      Switch with: bundle remove rack-openid2 && bundle add rack-openid
      No code changes are needed.
    MSG
  end
end
