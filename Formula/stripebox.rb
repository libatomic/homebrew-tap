# Written by stripebox's release workflow (scripts/homebrew.sh).
# Edits here are replaced on the next release.
class Stripebox < Formula
  desc "Stripe simulator for testing billing without Stripe"
  homepage "https://github.com/libatomic/passport-releases"
  version "0.11.1"

  on_macos do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.11.1/stripebox-0.11.1-darwin-arm64.tar.gz"
      sha256 "7dd9bee9546d8bc66f79d3140d85c095d0932d5c8c56078fb4859be20e695a17"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.11.1/stripebox-0.11.1-darwin-amd64.tar.gz"
      sha256 "d35496308e4c75cfab64ff1c18e9d25a4e9ac4aaa1e1a30d999a45e9b8c26f64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.11.1/stripebox-0.11.1-linux-arm64.tar.gz"
      sha256 "d4eeadb0c193da7c1a300035e36d638b701a6e229586b754c346f88e0af216e7"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.11.1/stripebox-0.11.1-linux-amd64.tar.gz"
      sha256 "3dcb9003517a6f34992de3dd08d8fa341e230e7fececf4c3cfac7457866799d7"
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
