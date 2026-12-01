# Written by stripebox's release workflow (scripts/homebrew.sh).
# Edits here are replaced on the next release.
class Stripebox < Formula
  desc "Stripe simulator for testing billing without Stripe"
  homepage "https://github.com/libatomic/passport-releases"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.7.0/stripebox-0.7.0-darwin-arm64.tar.gz"
      sha256 "2906e4c1f6049ea977702658babe44b79e15ba6c2b71495600c4fa9bc44d9f3e"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.7.0/stripebox-0.7.0-darwin-amd64.tar.gz"
      sha256 "125334b483b82051cf39b259b357a8ff52ef614f2a1c9934136b75155bf6b597"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.7.0/stripebox-0.7.0-linux-arm64.tar.gz"
      sha256 "1551ca8d7c9f6fad40344f1c54f06158ceccaaffec4b786308ed49ece3835fe2"
    end
    on_intel do
      url "https://github.com/libatomic/passport-releases/releases/download/stripebox-v0.7.0/stripebox-0.7.0-linux-amd64.tar.gz"
      sha256 "8a0e84c35aa9e3735532c9698d05be13cc3d844372dbbd0f763124f6d9cb888f"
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
