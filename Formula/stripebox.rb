# Written by stripebox's release workflow (scripts/homebrew.sh).
# Edits here are replaced on the next release.
class Stripebox < Formula
  desc "Stripe simulator for testing billing without Stripe"
  homepage "https://github.com/libatomic/passport-releases"
  version "0.10.1"

  on_macos do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.10.1/stripebox-0.10.1-darwin-arm64.tar.gz"
      sha256 "eba751ce96d40c425d521858862eab1853b81ff2c57f2ff9ac096a6f2ddd6fa0"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.10.1/stripebox-0.10.1-darwin-amd64.tar.gz"
      sha256 "75388d3b60cf0e2a76145b3e37e6d60ed1a9d99e00ac6b299e7232bb0928acef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.10.1/stripebox-0.10.1-linux-arm64.tar.gz"
      sha256 "ebeedbd33c8dfcf797a9ff59fb37393e16b9894737cc305de1a9a15787191811"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.10.1/stripebox-0.10.1-linux-amd64.tar.gz"
      sha256 "9c399932af73a6fc8d0ace15fb53feb98a9d35a1e33a29b7478c254a2b40e28e"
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
