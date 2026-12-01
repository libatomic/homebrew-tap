# Written by stripebox's release workflow (scripts/homebrew.sh).
# Edits here are replaced on the next release.
class Stripebox < Formula
  desc "Stripe simulator for testing billing without Stripe"
  homepage "https://github.com/libatomic/passport-releases"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.4.0/stripebox-0.4.0-darwin-arm64.tar.gz"
      sha256 "2c8205e7bf6c0e703c22ef33622c4264d6dba7cd6b486b3d021e84f5288808e9"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.4.0/stripebox-0.4.0-darwin-amd64.tar.gz"
      sha256 "148184e75e5023b53c6c02217cfb1e5fad9f9a0588ca9cc9493eea56eff55370"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.4.0/stripebox-0.4.0-linux-arm64.tar.gz"
      sha256 "2b87acdb36de30417bcf537190156282e7220d8abe79c6842422756068b1c7d0"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.4.0/stripebox-0.4.0-linux-amd64.tar.gz"
      sha256 "79c7237ed90db1dc057e5cbd628d007a7ff4d4688da872126b63df93f4bd992d"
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
