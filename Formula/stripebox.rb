# Written by stripebox's release workflow (scripts/homebrew.sh).
# Edits here are replaced on the next release.
class Stripebox < Formula
  desc "Stripe simulator for testing billing without Stripe"
  homepage "https://github.com/libatomic/passport-releases"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.8.0/stripebox-0.8.0-darwin-arm64.tar.gz"
      sha256 "7d761e0055aee5eba0ba326a1aace2b2e8a9f25f5bea7392f0ac7c2bcdbabe0e"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.8.0/stripebox-0.8.0-darwin-amd64.tar.gz"
      sha256 "1bd53999bcf954d7ccaee5b79c7d8768e8cf97c57c6c0368f4700183d9ccff14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.8.0/stripebox-0.8.0-linux-arm64.tar.gz"
      sha256 "81c812cc597e6acdd5187830ce49e6e6ad729dd801e0ced703694873c12f7a66"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.8.0/stripebox-0.8.0-linux-amd64.tar.gz"
      sha256 "936cb1c2eec74f24287418a3cc5703ffd20373b227870a41006379c245b8abdc"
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
