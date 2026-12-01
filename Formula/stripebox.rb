# Written by stripebox's release workflow (scripts/homebrew.sh).
# Edits here are replaced on the next release.
class Stripebox < Formula
  desc "Stripe simulator for testing billing without Stripe"
  homepage "https://github.com/libatomic/passport-releases"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.6.0/stripebox-0.6.0-darwin-arm64.tar.gz"
      sha256 "b270884a712a820dcf9d76be1054db7778ace2184bd7242646e6d490babba5b8"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.6.0/stripebox-0.6.0-darwin-amd64.tar.gz"
      sha256 "9633b67b60ec259308d638ca66a75d700d2e5784a31491bc78cc0a31bbd9b36c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.6.0/stripebox-0.6.0-linux-arm64.tar.gz"
      sha256 "7438ddb579d2535cd59a2e1c2425c191220c4370b24d0bacf740016d7ca79d67"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.6.0/stripebox-0.6.0-linux-amd64.tar.gz"
      sha256 "51354d60573685b841c38058826e41e9ffb458ef3fb193439ce913481d19ab15"
    end
  end

  def install
    bin.install "stripebox"
  end

  def caveats
    <<~EOS
      Run the simulator with:
        stripebox --addr :12111

      Then point Stripe clients at http://localhost:12111 (the API is at /v1),
      open the dashboard at http://localhost:12111/, and drive the clock and
      billing settings through http://localhost:12111/_sim/v1.

      Useful flags: --data <file> keeps accounts in SQLite;
      --account name:sk_test_…:pk_test_… makes an account with fixed keys;
      --accept-any-test-key makes one for any sk_test_ key it is given.
      stripebox --help lists the rest.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stripebox --version")
  end
end
