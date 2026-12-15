# Written by stripebox's release workflow (scripts/homebrew.sh).
# Edits here are replaced on the next release.
class Stripebox < Formula
  desc "Stripe simulator for testing billing without Stripe"
  homepage "https://github.com/libatomic/passport-releases"
  version "0.11.0"

  on_macos do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.11.0/stripebox-0.11.0-darwin-arm64.tar.gz"
      sha256 "2946491aec5a9ea12494e39a5f60d1e5bc54196fc6fe0c1f0b6b39c22a434dba"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.11.0/stripebox-0.11.0-darwin-amd64.tar.gz"
      sha256 "7b45ca9ca2d8b9bdd7bce75804112269371e2273a60f370e93c51deb4df724b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.11.0/stripebox-0.11.0-linux-arm64.tar.gz"
      sha256 "a612f72fd580e754dd8e51874ea007430ac2313ed432e5fd9ab5cb17c2bd3a17"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.11.0/stripebox-0.11.0-linux-amd64.tar.gz"
      sha256 "d9090f7b7baf69c72cd2d1d84638015e37fff45b4fc44427fe1964d64c48ef6c"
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
