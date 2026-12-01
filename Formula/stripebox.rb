# Written by stripebox's release workflow (scripts/homebrew.sh).
# Edits here are replaced on the next release.
class Stripebox < Formula
  desc "Stripe simulator for testing billing without Stripe"
  homepage "https://github.com/libatomic/passport-releases"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.3.0/stripebox-0.3.0-darwin-arm64.tar.gz"
      sha256 "30eb3b14f3506f97a5deaa9f8025393728a58d55496ad2ee0da78ba3a62b5a64"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.3.0/stripebox-0.3.0-darwin-amd64.tar.gz"
      sha256 "b105f48077f0670992e55549c65b59b863f409f60c9e8ea0a3d801f970b1853d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.3.0/stripebox-0.3.0-linux-arm64.tar.gz"
      sha256 "51e00e4324c601cd151c57bc24ae41f0536ad35391019f529dd4a6c2efce1eeb"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.3.0/stripebox-0.3.0-linux-amd64.tar.gz"
      sha256 "04bd740964583faf95e83ebcec4782c0e65b96a106d93d796f489b1a8ea00f21"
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
