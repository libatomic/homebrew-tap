# Written by stripebox's release workflow (scripts/homebrew.sh).
# Edits here are replaced on the next release.
class Stripebox < Formula
  desc "Stripe simulator for testing billing without Stripe"
  homepage "https://github.com/libatomic/passport-releases"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.2.0/stripebox-0.2.0-darwin-arm64.tar.gz"
      sha256 "a9de49d8cdf37c4eb209605e98dc42fb2d574e2703fdee699729da382318d282"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.2.0/stripebox-0.2.0-darwin-amd64.tar.gz"
      sha256 "23dbbf42bbfc6a61f18eb5825e17da372bdfa40cee1dcd62fdcee6d61e594ced"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.2.0/stripebox-0.2.0-linux-arm64.tar.gz"
      sha256 "0074c8bfdbf9b632d9f1a8fd7e57ee0431f1ccb84d90ab700a8a7c2103f486af"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.2.0/stripebox-0.2.0-linux-amd64.tar.gz"
      sha256 "28aa1e441146e8faaf741f2204c4d538931d092784a71f5b4900ccb7f5be181b"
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
